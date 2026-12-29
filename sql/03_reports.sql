update Payment
set PaymentStatus = 'Paid'
where OrderID = 4;

delete from Branch
where BranchID = 10 and IsActive = 0;

select o.OrderID, o.OrderChannel, o.DeliveryAddress, p.PaymentMode, p.AmountPaid
from Orders o
inner join Payment p on o.OrderID = p.OrderID
where o.DeliveryAddress is null
  and p.PaymentMode in ('E-Wallet', 'Card')
  and p.AmountPaid between 200.00 and 500.00;

select MenuID, ItemName, Category, UnitPrice
from Menu
where (ItemName like '%Burger%' or Category = 'Beverages')
  and not IsAvailable = 0;
go

select o.OrderChannel,
       count(o.OrderID) as TotalOrders,
       min(p.AmountPaid) as LowestOrder,
       max(p.AmountPaid) as HighestOrder,
       cast(avg(p.AmountPaid) as decimal(8,2)) as AverageOrderValue,
       sum(p.AmountPaid) as TotalRevenue
from Orders o
inner join Payment p on o.OrderID = p.OrderID
group by o.OrderChannel
having sum(p.AmountPaid) > 800.00
order by TotalRevenue desc;
go

select o.OrderID,
       b.BranchName,
       e.FirstName + ' ' + e.LastName as ProcessedBy,
       o.OrderChannel,
       m.ItemName,
       od.Quantity,
       od.Subtotal
from Orders o
inner join Branch b on o.BranchID = b.BranchID
inner join Employee e on o.EmployeeID = e.EmployeeID
inner join OrderDetails od on o.OrderID = od.OrderID
inner join Menu m on od.MenuID = m.MenuID
order by o.OrderID asc;

select m.MenuID, m.ItemName, m.Category, m.UnitPrice, od.OrderDetailID
from Menu m
left outer join OrderDetails od on m.MenuID = od.MenuID
where od.OrderDetailID is null;

select e.EmployeeID,
       e.FirstName + ' ' + e.LastName as EmployeeName,
       e.Role,
       isnull(mgr.FirstName + ' ' + mgr.LastName, 'Top-Level Manager') as ReportsTo
from Employee e
left join Employee mgr on e.ManagerID = mgr.EmployeeID;

select MenuID, ItemName, Category, UnitPrice
from Menu
where UnitPrice > (select avg(UnitPrice) from Menu)
order by UnitPrice desc;

select b.BranchID, b.BranchName, b.City
from Branch b
where exists (
    select 1
    from Inventory i
    where i.BranchID = b.BranchID
      and i.StockQty < i.ReorderLevel
);
go

use FoodServiceDB_Final;
go

create table Order_UNF (
    OrderID int primary key,
    OrderDate datetime,
    OrderChannel varchar(20),
    BranchName varchar(100),
    City varchar(80),
    EmployeeName varchar(100),
    ItemsOrdered varchar(255),
    Quantities varchar(50),
    PaymentMode varchar(20),
    AmountPaid decimal(8,2)
);

insert into Order_UNF values
(1, '2026-11-25 11:30:00', 'Walk-In', 'Valenzuela Main', 'Valenzuela', 'Alyssa Santos', 'Crispy Chicken Burger, Matcha Iced Latte', '2, 2', 'Cash', 340.00),
(2, '2026-11-25 12:15:00', 'Delivery', 'Valenzuela Main', 'Valenzuela', 'Alyssa Santos', 'Double Smash Burger, Cheesy Bacon Fries', '1, 2', 'E-Wallet', 275.00);

create table Order_1NF (
    OrderID int,
    MenuID int,
    OrderDate datetime,
    OrderChannel varchar(20),
    BranchName varchar(100),
    City varchar(80),
    EmployeeName varchar(100),
    ItemName varchar(100),
    UnitPrice decimal(8,2),
    Quantity int,
    Subtotal decimal(8,2),
    PaymentMode varchar(20),
    AmountPaid decimal(8,2),
    primary key (OrderID, MenuID)
);

insert into Order_1NF values
(1, 1, '2026-11-25 11:30:00', 'Walk-In', 'Valenzuela Main', 'Valenzuela', 'Alyssa Santos', 'Crispy Chicken Burger', 95.00, 2, 190.00, 'Cash', 340.00),
(1, 4, '2026-11-25 11:30:00', 'Walk-In', 'Valenzuela Main', 'Valenzuela', 'Alyssa Santos', 'Matcha Iced Latte', 75.00, 2, 150.00, 'Cash', 340.00);

create table Orders_2NF (
    OrderID int primary key,
    OrderDate datetime,
    OrderChannel varchar(20),
    BranchID int,
    BranchName varchar(100),
    City varchar(80),
    EmployeeID int,
    EmployeeName varchar(100),
    PaymentMode varchar(20),
    AmountPaid decimal(8,2)
);

insert into Orders_2NF values
(1, '2026-11-25 11:30:00', 'Walk-In', 1, 'Valenzuela Main', 'Valenzuela', 2, 'Alyssa Santos', 'Cash', 340.00),
(2, '2026-11-25 12:15:00', 'Delivery', 1, 'Valenzuela Main', 'Valenzuela', 2, 'Alyssa Santos', 'E-Wallet', 275.00);

select * from Order_UNF;
select * from Order_1NF;
select * from Orders_2NF;
go
create database FoodServiceDB_Final;
go
use FoodServiceDB_Final;
go

create table Branch (
    BranchID int identity(1,1) primary key,
    BranchName varchar(100) not null,
    City varchar(80) not null,
    IsActive bit not null default 1
);

create table Employee (
    EmployeeID int identity(1,1) primary key,
    BranchID int not null,
    ManagerID int null,
    FirstName varchar(50) not null,
    LastName varchar(50) not null,
    Role varchar(50) not null,
    HourlyRate decimal(8,2) not null check (HourlyRate > 0),
    constraint FK_Employee_Branch foreign key (BranchID) references Branch(BranchID),
    constraint FK_Employee_Manager foreign key (ManagerID) references Employee(EmployeeID)
);

create table Menu (
    MenuID int identity(1,1) primary key,
    ItemName varchar(100) not null,
    Category varchar(50) not null,
    UnitPrice decimal(8,2) not null check (UnitPrice > 0),
    IsAvailable bit not null default 1
);

create table Inventory (
    InventoryID int identity(1,1) primary key,
    BranchID int not null,
    MenuID int not null,
    StockQty int not null check (StockQty >= 0),
    ReorderLevel int not null check (ReorderLevel >= 0),
    constraint FK_Inventory_Branch foreign key (BranchID) references Branch(BranchID),
    constraint FK_Inventory_Menu foreign key (MenuID) references Menu(MenuID),
    constraint UQ_Branch_Menu unique (BranchID, MenuID)
);

create table Orders (
    OrderID int identity(1,1) primary key,
    BranchID int not null,
    EmployeeID int not null,
    OrderChannel varchar(20) not null check (OrderChannel in ('Walk-In', 'Drive-Through', 'Delivery')),
    DeliveryAddress varchar(150) null,
    OrderDate datetime not null default getdate(),
    constraint FK_Orders_Branch foreign key (BranchID) references Branch(BranchID),
    constraint FK_Orders_Employee foreign key (EmployeeID) references Employee(EmployeeID)
);

create table OrderDetails (
    OrderDetailID int identity(1,1) primary key,
    OrderID int not null,
    MenuID int not null,
    Quantity int not null check (Quantity > 0),
    Subtotal decimal(8,2) not null check (Subtotal >= 0),
    constraint FK_OrderDetails_Orders foreign key (OrderID) references Orders(OrderID),
    constraint FK_OrderDetails_Menu foreign key (MenuID) references Menu(MenuID)
);

create table Payment (
    PaymentID int identity(1,1) primary key,
    OrderID int not null unique,
    PaymentMode varchar(20) not null check (PaymentMode in ('Cash', 'E-Wallet', 'Card')),
    AmountPaid decimal(8,2) not null check (AmountPaid >= 0),
    PaymentStatus varchar(20) not null check (PaymentStatus in ('Paid', 'Pending', 'Refunded')),
    PaymentDate datetime not null default getdate(),
    constraint FK_Payment_Orders foreign key (OrderID) references Orders(OrderID)
);
go



insert into Branch (BranchName, City, IsActive) values
('Valenzuela Main', 'Valenzuela', 1),
('Malinta Hub', 'Valenzuela', 1),
('Obando Coastal', 'Obando', 1),
('Karuhatan Express', 'Valenzuela', 1),
('Paso de Blas', 'Valenzuela', 1),
('Marulas Center', 'Valenzuela', 1),
('Polo Heritage', 'Valenzuela', 1),
('Maysan Plaza', 'Valenzuela', 1),
('Meycauayan Gateway', 'Meycauayan', 1),
('Dalandanan Corner', 'Valenzuela', 0);

insert into Employee (BranchID, ManagerID, FirstName, LastName, Role, HourlyRate) values
(1, null, 'Marco', 'Reyes', 'Branch Manager', 150.00),
(1, 1, 'Alyssa', 'Santos', 'Cashier', 85.00),
(1, 1, 'Ken', 'Navarro', 'Kitchen Crew', 80.00),
(2, null, 'Bianca', 'Cruz', 'Branch Manager', 150.00),
(2, 4, 'Paolo', 'Mendoza', 'Drive-Thru Crew', 85.00),
(2, 4, 'Trisha', 'Bautista', 'Kitchen Crew', 80.00),
(3, null, 'Rafael', 'Villanueva', 'Branch Manager', 150.00),
(3, 7, 'Camille', 'Soriano', 'Cashier', 85.00),
(4, 1, 'Gabriel', 'Lim', 'Shift Supervisor', 110.00),
(5, null, 'Denise', 'Ramos', 'Branch Manager', 150.00),
(5, 10, 'Justin', 'Aquino', 'Delivery Dispatcher', 85.00),
(6, 10, 'Kyla', 'Flores', 'Cashier', 85.00);

insert into Menu (ItemName, Category, UnitPrice, IsAvailable) values
('Crispy Chicken Burger', 'Burgers', 95.00, 1),
('Cheesy Bacon Fries', 'Sides', 65.00, 1),
('Double Smash Burger', 'Burgers', 145.00, 1),
('Matcha Iced Latte', 'Beverages', 75.00, 1),
('Spicy Buffalo Wings', 'Meals', 160.00, 1),
('Classic Beef Burger', 'Burgers', 85.00, 1),
('Chicken Pastil Rice Bowl', 'Meals', 90.00, 1),
('Salted Caramel Frappe', 'Beverages', 95.00, 1),
('Mozzarella Sticks', 'Sides', 80.00, 1),
('Grilled Chicken Wrap', 'Meals', 110.00, 1),
('Brown Sugar Milk Tea', 'Beverages', 85.00, 1),
('Truffle Mushroom Burger', 'Burgers', 175.00, 0);

insert into Inventory (BranchID, MenuID, StockQty, ReorderLevel) values
(1, 1, 50, 15),
(1, 2, 8, 10),
(1, 3, 25, 10),
(1, 4, 40, 12),
(1, 7, 35, 10),
(2, 1, 30, 15),
(2, 4, 5, 10),
(2, 6, 22, 10),
(3, 1, 18, 10),
(3, 5, 4, 8),
(3, 8, 20, 10),
(4, 2, 15, 10),
(5, 7, 28, 12),
(5, 11, 6, 10),
(6, 9, 19, 10);

insert into Orders (BranchID, EmployeeID, OrderChannel, DeliveryAddress, OrderDate) values
(1, 2, 'Walk-In', null, '2026-11-25 11:30:00'),
(1, 2, 'Delivery', '124 McArthur Hwy, Arkong Bato, Valenzuela', '2026-11-25 12:15:00'),
(2, 5, 'Drive-Through', null, '2026-11-25 13:05:00'),
(1, 2, 'Delivery', '45 Pio Valenzuela St, Marulas, Valenzuela', '2026-11-25 14:20:00'),
(3, 8, 'Walk-In', null, '2026-11-25 15:10:00'),
(2, 5, 'Drive-Through', null, '2026-11-25 16:40:00'),
(4, 9, 'Delivery', '88 Maysan Rd, Paso de Blas, Valenzuela', '2026-11-26 10:15:00'),
(5, 11, 'Delivery', '12 Paliwas St, Obando, Bulacan', '2026-11-26 11:05:00'),
(3, 8, 'Walk-In', null, '2026-11-26 11:50:00'),
(6, 12, 'Walk-In', null, '2026-11-26 12:30:00'),
(2, 5, 'Drive-Through', null, '2026-11-26 13:15:00'),
(1, 2, 'Delivery', '310 Karuhatan Rd, Valenzuela', '2026-11-26 14:00:00');

insert into OrderDetails (OrderID, MenuID, Quantity, Subtotal) values
(1, 1, 2, 190.00),
(1, 4, 2, 150.00),
(2, 3, 1, 145.00),
(2, 2, 2, 130.00),
(3, 1, 3, 285.00),
(4, 4, 4, 300.00),
(5, 5, 1, 160.00),
(5, 8, 1, 95.00),
(6, 6, 2, 170.00),
(7, 7, 3, 270.00),
(8, 9, 2, 160.00),
(8, 11, 2, 170.00),
(9, 10, 2, 220.00),
(10, 1, 1, 95.00),
(11, 3, 2, 290.00),
(12, 7, 2, 180.00);

insert into Payment (OrderID, PaymentMode, AmountPaid, PaymentStatus, PaymentDate) values
(1, 'Cash', 340.00, 'Paid', '2026-11-25 11:31:00'),
(2, 'E-Wallet', 275.00, 'Paid', '2026-11-25 12:16:00'),
(3, 'Card', 285.00, 'Paid', '2026-11-25 13:06:00'),
(4, 'E-Wallet', 300.00, 'Pending', '2026-11-25 14:21:00'),
(5, 'Cash', 255.00, 'Paid', '2026-11-25 15:11:00'),
(6, 'E-Wallet', 170.00, 'Paid', '2026-11-25 16:41:00'),
(7, 'Card', 270.00, 'Paid', '2026-11-26 10:16:00'),
(8, 'E-Wallet', 330.00, 'Paid', '2026-11-26 11:06:00'),
(9, 'Cash', 220.00, 'Paid', '2026-11-26 11:51:00'),
(10, 'Cash', 95.00, 'Paid', '2026-11-26 12:31:00'),
(11, 'Card', 290.00, 'Paid', '2026-11-26 13:16:00'),
(12, 'E-Wallet', 180.00, 'Pending', '2026-11-26 14:01:00');
go

select 'Branch' as TableName, count(*) as TotalRows from Branch
union all select 'Employee', count(*) from Employee
union all select 'Menu', count(*) from Menu
union all select 'Inventory', count(*) from Inventory
union all select 'Orders', count(*) from Orders
union all select 'OrderDetails', count(*) from OrderDetails
union all select 'Payment', count(*) from Payment;
go

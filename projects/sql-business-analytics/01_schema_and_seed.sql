/*
Project: SQL Business Analytics
Database: SQL Server
Purpose: Create a small synthetic e-commerce dataset for portfolio analysis.

All records are fictional. Run in a dedicated development/sandbox database.
*/

IF OBJECT_ID('dbo.OrderItems', 'U') IS NOT NULL DROP TABLE dbo.OrderItems;
IF OBJECT_ID('dbo.Orders', 'U') IS NOT NULL DROP TABLE dbo.Orders;
IF OBJECT_ID('dbo.Products', 'U') IS NOT NULL DROP TABLE dbo.Products;
IF OBJECT_ID('dbo.Customers', 'U') IS NOT NULL DROP TABLE dbo.Customers;
GO

CREATE TABLE dbo.Customers
(
    CustomerID       INT           NOT NULL PRIMARY KEY,
    CustomerName     NVARCHAR(100) NOT NULL,
    City             NVARCHAR(60)  NOT NULL,
    CustomerSegment  NVARCHAR(30)  NOT NULL,
    SignupDate       DATE          NOT NULL
);

CREATE TABLE dbo.Products
(
    ProductID        INT            NOT NULL PRIMARY KEY,
    ProductName      NVARCHAR(100)  NOT NULL,
    Category         NVARCHAR(50)   NOT NULL,
    ListPrice        DECIMAL(10,2)  NOT NULL CHECK (ListPrice >= 0)
);

CREATE TABLE dbo.Orders
(
    OrderID          INT           NOT NULL PRIMARY KEY,
    CustomerID       INT           NOT NULL,
    OrderDate        DATE          NOT NULL,
    OrderStatus      NVARCHAR(20)  NOT NULL,
    CONSTRAINT FK_Orders_Customers
        FOREIGN KEY (CustomerID) REFERENCES dbo.Customers(CustomerID),
    CONSTRAINT CK_Orders_Status
        CHECK (OrderStatus IN ('Completed', 'Cancelled', 'Returned'))
);

CREATE TABLE dbo.OrderItems
(
    OrderItemID      INT            NOT NULL PRIMARY KEY,
    OrderID          INT            NOT NULL,
    ProductID        INT            NOT NULL,
    Quantity         INT            NOT NULL CHECK (Quantity > 0),
    UnitPrice        DECIMAL(10,2)  NOT NULL CHECK (UnitPrice >= 0),
    CONSTRAINT FK_OrderItems_Orders
        FOREIGN KEY (OrderID) REFERENCES dbo.Orders(OrderID),
    CONSTRAINT FK_OrderItems_Products
        FOREIGN KEY (ProductID) REFERENCES dbo.Products(ProductID)
);
GO

INSERT INTO dbo.Customers (CustomerID, CustomerName, City, CustomerSegment, SignupDate)
VALUES
(1, 'Aarav Mehta', 'Bengaluru', 'Business', '2024-01-12'),
(2, 'Diya Rao', 'Hyderabad', 'Consumer', '2024-02-03'),
(3, 'Kabir Shah', 'Mumbai', 'Business', '2024-02-19'),
(4, 'Anaya Iyer', 'Chennai', 'Consumer', '2024-03-05'),
(5, 'Ishaan Das', 'Kolkata', 'Consumer', '2024-04-11'),
(6, 'Mira Nair', 'Pune', 'Business', '2024-05-22'),
(7, 'Reyansh Patel', 'Ahmedabad', 'Consumer', '2024-06-14'),
(8, 'Sara Khan', 'Delhi', 'Business', '2024-07-01');

INSERT INTO dbo.Products (ProductID, ProductName, Category, ListPrice)
VALUES
(101, 'Wireless Mouse', 'Accessories', 799.00),
(102, 'Mechanical Keyboard', 'Accessories', 2499.00),
(103, 'USB-C Hub', 'Accessories', 1899.00),
(104, '27-inch Monitor', 'Displays', 14999.00),
(105, 'Laptop Stand', 'Accessories', 1299.00),
(106, 'Webcam HD', 'Peripherals', 3299.00),
(107, 'Noise-Cancelling Headset', 'Peripherals', 5999.00),
(108, 'Portable SSD 1TB', 'Storage', 6999.00);

INSERT INTO dbo.Orders (OrderID, CustomerID, OrderDate, OrderStatus)
VALUES
(5001, 1, '2025-01-08', 'Completed'),
(5002, 2, '2025-01-19', 'Completed'),
(5003, 3, '2025-02-02', 'Completed'),
(5004, 1, '2025-02-21', 'Completed'),
(5005, 4, '2025-03-03', 'Completed'),
(5006, 5, '2025-03-18', 'Cancelled'),
(5007, 6, '2025-04-04', 'Completed'),
(5008, 2, '2025-04-16', 'Completed'),
(5009, 7, '2025-05-07', 'Returned'),
(5010, 8, '2025-05-22', 'Completed'),
(5011, 3, '2025-06-10', 'Completed'),
(5012, 1, '2025-06-25', 'Completed'),
(5013, 6, '2025-07-02', 'Completed'),
(5014, 4, '2025-07-19', 'Completed');

INSERT INTO dbo.OrderItems (OrderItemID, OrderID, ProductID, Quantity, UnitPrice)
VALUES
(1, 5001, 101, 2, 749.00), (2, 5001, 103, 1, 1799.00),
(3, 5002, 102, 1, 2399.00), (4, 5002, 105, 1, 1199.00),
(5, 5003, 104, 1, 14499.00), (6, 5003, 101, 2, 749.00),
(7, 5004, 107, 1, 5799.00), (8, 5004, 103, 2, 1799.00),
(9, 5005, 106, 1, 3199.00), (10, 5005, 101, 1, 749.00),
(11, 5006, 108, 1, 6799.00),
(12, 5007, 108, 2, 6799.00), (13, 5007, 105, 2, 1199.00),
(14, 5008, 102, 1, 2399.00), (15, 5008, 107, 1, 5799.00),
(16, 5009, 104, 1, 14499.00),
(17, 5010, 106, 2, 3199.00), (18, 5010, 103, 1, 1799.00),
(19, 5011, 108, 1, 6799.00), (20, 5011, 102, 1, 2399.00),
(21, 5012, 104, 1, 14499.00), (22, 5012, 101, 3, 749.00),
(23, 5013, 107, 1, 5799.00), (24, 5013, 105, 1, 1199.00),
(25, 5014, 106, 1, 3199.00), (26, 5014, 103, 2, 1799.00);
GO

-- Helpful indexes for common join and filter paths.
CREATE INDEX IX_Orders_CustomerID_OrderDate
    ON dbo.Orders (CustomerID, OrderDate);

CREATE INDEX IX_OrderItems_OrderID
    ON dbo.OrderItems (OrderID);

CREATE INDEX IX_OrderItems_ProductID
    ON dbo.OrderItems (ProductID);
GO

-- Basic row-count validation.
SELECT 'Customers' AS TableName, COUNT(*) AS RowCount FROM dbo.Customers
UNION ALL
SELECT 'Products', COUNT(*) FROM dbo.Products
UNION ALL
SELECT 'Orders', COUNT(*) FROM dbo.Orders
UNION ALL
SELECT 'OrderItems', COUNT(*) FROM dbo.OrderItems;
GO

/*
    SalesPractice database for SQL Server
    Synthetic training dataset:
      2,000 customers
      10 categories
      500 products
      50,000 orders
      100,000+ order items (2-4 per order)

    Run the entire script in SQL Server Management Studio (SSMS) or Azure Data Studio.
    WARNING: If SalesPractice already exists, this script drops and recreates it.
*/

USE master;
GO

IF DB_ID(N'SalesPractice') IS NOT NULL
BEGIN
    ALTER DATABASE SalesPractice SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE SalesPractice;
END;
GO

CREATE DATABASE SalesPractice;
GO
USE SalesPractice;
GO

CREATE TABLE dbo.Categories (
    CategoryID int NOT NULL PRIMARY KEY,
    CategoryName nvarchar(50) NOT NULL UNIQUE
);

CREATE TABLE dbo.Customers (
    CustomerID int NOT NULL PRIMARY KEY,
    FirstName nvarchar(40) NOT NULL,
    LastName nvarchar(40) NOT NULL,
    Email nvarchar(120) NOT NULL UNIQUE,
    City nvarchar(60) NOT NULL,
    Country nvarchar(60) NOT NULL,
    SignupDate date NOT NULL
);

CREATE TABLE dbo.Products (
    ProductID int NOT NULL PRIMARY KEY,
    ProductName nvarchar(100) NOT NULL,
    CategoryID int NOT NULL,
    UnitPrice decimal(10,2) NOT NULL,
    IsActive bit NOT NULL,
    CONSTRAINT FK_Products_Categories
        FOREIGN KEY (CategoryID) REFERENCES dbo.Categories(CategoryID)
);

CREATE TABLE dbo.Orders (
    OrderID int NOT NULL PRIMARY KEY,
    CustomerID int NOT NULL,
    OrderDate date NOT NULL,
    OrderStatus varchar(20) NOT NULL,
    SalesChannel varchar(20) NOT NULL,
    ShippingCountry nvarchar(60) NOT NULL,
    CONSTRAINT FK_Orders_Customers
        FOREIGN KEY (CustomerID) REFERENCES dbo.Customers(CustomerID),
    CONSTRAINT CK_Orders_Status
        CHECK (OrderStatus IN ('Delivered','Shipped','Processing','Cancelled','Returned'))
);

CREATE TABLE dbo.OrderItems (
    OrderItemID bigint IDENTITY(1,1) NOT NULL PRIMARY KEY,
    OrderID int NOT NULL,
    ProductID int NOT NULL,
    Quantity int NOT NULL,
    UnitPrice decimal(10,2) NOT NULL,
    DiscountPct decimal(5,2) NOT NULL,
    LineTotal AS CONVERT(decimal(12,2), Quantity * UnitPrice * (1 - DiscountPct / 100.0)) PERSISTED,
    CONSTRAINT FK_OrderItems_Orders
        FOREIGN KEY (OrderID) REFERENCES dbo.Orders(OrderID),
    CONSTRAINT FK_OrderItems_Products
        FOREIGN KEY (ProductID) REFERENCES dbo.Products(ProductID),
    CONSTRAINT CK_OrderItems_Quantity CHECK (Quantity BETWEEN 1 AND 10),
    CONSTRAINT CK_OrderItems_Discount CHECK (DiscountPct BETWEEN 0 AND 30)
);
GO

INSERT INTO dbo.Categories (CategoryID, CategoryName)
VALUES
(1,N'Electronics'),(2,N'Computers'),(3,N'Home & Kitchen'),
(4,N'Sports'),(5,N'Books'),(6,N'Clothing'),(7,N'Beauty'),
(8,N'Toys'),(9,N'Office'),(10,N'Outdoor');

-- 2,000 deterministic synthetic customers
;WITH N AS (
    SELECT TOP (2000) ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.all_objects a CROSS JOIN sys.all_objects b
),
FirstNames AS (
    SELECT * FROM (VALUES
      (1,N'Alex'),(2,N'Sara'),(3,N'Mohamed'),(4,N'Emma'),(5,N'Adam'),
      (6,N'Olivia'),(7,N'Youssef'),(8,N'Sofia'),(9,N'Lucas'),(10,N'Ines'),
      (11,N'Noah'),(12,N'Lina'),(13,N'Ryan'),(14,N'Lea'),(15,N'Amir'),
      (16,N'Jade'),(17,N'Leo'),(18,N'Maya'),(19,N'Karim'),(20,N'Chloe')
    ) v(id, name)
),
LastNames AS (
    SELECT * FROM (VALUES
      (1,N'Martin'),(2,N'Bernard'),(3,N'Dubois'),(4,N'Thomas'),(5,N'Robert'),
      (6,N'Richard'),(7,N'Petit'),(8,N'Durand'),(9,N'Leroy'),(10,N'Moreau'),
      (11,N'Simon'),(12,N'Laurent'),(13,N'Lefebvre'),(14,N'Michel'),(15,N'Garcia'),
      (16,N'David'),(17,N'Bertrand'),(18,N'Roux'),(19,N'Vincent'),(20,N'Fournier')
    ) v(id, name)
),
Places AS (
    SELECT * FROM (VALUES
      (1,N'Brussels',N'Belgium'),(2,N'Antwerp',N'Belgium'),
      (3,N'Ghent',N'Belgium'),(4,N'Liege',N'Belgium'),
      (5,N'Paris',N'France'),(6,N'Lille',N'France'),
      (7,N'Amsterdam',N'Netherlands'),(8,N'Rotterdam',N'Netherlands'),
      (9,N'Luxembourg City',N'Luxembourg'),(10,N'Lisbon',N'Portugal'),
      (11,N'Porto',N'Portugal'),(12,N'Berlin',N'Germany'),
      (13,N'Madrid',N'Spain'),(14,N'Milan',N'Italy'),
      (15,N'London',N'United Kingdom'),(16,N'Dublin',N'Ireland')
    ) v(id, city, country)
)
INSERT INTO dbo.Customers
    (CustomerID, FirstName, LastName, Email, City, Country, SignupDate)
SELECT
    n,
    f.name,
    l.name,
    CONCAT(N'customer', n, N'@example.com'),
    p.city,
    p.country,
    DATEADD(day, (n * 17) % 1800, CONVERT(date,'2020-01-01'))
FROM N
JOIN FirstNames f ON f.id = ((n - 1) % 20) + 1
JOIN LastNames l ON l.id = ((n * 7 - 1) % 20) + 1
JOIN Places p ON p.id = ((n * 3 - 1) % 16) + 1;
GO

-- 500 products: 50 products per category
;WITH N AS (
    SELECT TOP (500) ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.all_objects a CROSS JOIN sys.all_objects b
),
ProductTypes AS (
    SELECT * FROM (VALUES
      (1,N'Wireless Headphones',N'Electronics'),
      (2,N'USB-C Hub',N'Electronics'),
      (3,N'Smart Watch',N'Electronics'),
      (4,N'Laptop',N'Computers'),
      (5,N'Monitor',N'Computers'),
      (6,N'Keyboard',N'Computers'),
      (7,N'Coffee Maker',N'Home & Kitchen'),
      (8,N'Blender',N'Home & Kitchen'),
      (9,N'Cookware Set',N'Home & Kitchen'),
      (10,N'Yoga Mat',N'Sports'),
      (11,N'Running Shoes',N'Sports'),
      (12,N'Dumbbell Set',N'Sports'),
      (13,N'Data Engineering Book',N'Books'),
      (14,N'Novel',N'Books'),
      (15,N'Programming Guide',N'Books'),
      (16,N'T-Shirt',N'Clothing'),
      (17,N'Jacket',N'Clothing'),
      (18,N'Sneakers',N'Clothing'),
      (19,N'Skin Care Set',N'Beauty'),
      (20,N'Perfume',N'Beauty'),
      (21,N'Toy Car',N'Toys'),
      (22,N'Building Blocks',N'Toys'),
      (23,N'Board Game',N'Toys'),
      (24,N'Office Chair',N'Office'),
      (25,N'Notebook Pack',N'Office'),
      (26,N'Desk Lamp',N'Office'),
      (27,N'Camping Tent',N'Outdoor'),
      (28,N'Backpack',N'Outdoor'),
      (29,N'Water Bottle',N'Outdoor'),
      (30,N'Portable Speaker',N'Electronics')
    ) v(id, product_name, category_name)
)
INSERT INTO dbo.Products (ProductID, ProductName, CategoryID, UnitPrice, IsActive)
SELECT
    N.n,
    CONCAT(t.product_name, N' Model ', RIGHT(CONCAT('000', N.n), 3)),
    c.CategoryID,
    CONVERT(decimal(10,2), 8 + ((N.n * 37) % 900) / 3.0),
    CASE WHEN N.n % 17 = 0 THEN 0 ELSE 1 END
FROM N
JOIN ProductTypes t ON t.id = ((N.n - 1) % 30) + 1
JOIN dbo.Categories c ON c.CategoryName = t.category_name;
GO

-- Exactly 50,000 orders, dated 2022-2025
;WITH Digits AS (
    SELECT n FROM (VALUES (0),(1),(2),(3),(4),(5),(6),(7),(8),(9)) d(n)
),
Numbers AS (
    SELECT TOP (50000)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM Digits a
    CROSS JOIN Digits b
    CROSS JOIN Digits c
    CROSS JOIN Digits d
    CROSS JOIN Digits e
)
INSERT INTO dbo.Orders
    (OrderID, CustomerID, OrderDate, OrderStatus, SalesChannel, ShippingCountry)
SELECT
    n,
    ((n * 37 - 1) % 2000) + 1,
    DATEADD(day, (n * 13) % 1461, CONVERT(date,'2022-01-01')),
    CASE
      WHEN n % 23 = 0 THEN 'Cancelled'
      WHEN n % 19 = 0 THEN 'Returned'
      WHEN n % 5 = 0 THEN 'Processing'
      WHEN n % 3 = 0 THEN 'Shipped'
      ELSE 'Delivered'
    END,
    CASE n % 4
      WHEN 0 THEN 'Website'
      WHEN 1 THEN 'Mobile'
      WHEN 2 THEN 'Marketplace'
      ELSE 'Store'
    END,
    CASE (n * 7) % 8
      WHEN 0 THEN N'Belgium'
      WHEN 1 THEN N'France'
      WHEN 2 THEN N'Netherlands'
      WHEN 3 THEN N'Luxembourg'
      WHEN 4 THEN N'Portugal'
      WHEN 5 THEN N'Germany'
      WHEN 6 THEN N'Spain'
      ELSE N'United Kingdom'
    END
FROM Numbers;
GO

-- 2-4 line items per order (150,000 items total)
;WITH LineNumbers AS (
    SELECT n FROM (VALUES (1),(2),(3),(4)) v(n)
)
INSERT INTO dbo.OrderItems (OrderID, ProductID, Quantity, UnitPrice, DiscountPct)
SELECT
    o.OrderID,
    ((o.OrderID * 13 + l.n * 71 - 1) % 500) + 1,
    ((o.OrderID + l.n * 3) % 5) + 1,
    p.UnitPrice,
    CASE
      WHEN (o.OrderID + l.n) % 10 = 0 THEN 20.00
      WHEN (o.OrderID + l.n) % 5 = 0 THEN 10.00
      WHEN (o.OrderID + l.n) % 3 = 0 THEN 5.00
      ELSE 0.00
    END
FROM dbo.Orders o
CROSS JOIN LineNumbers l
JOIN dbo.Products p
  ON p.ProductID = ((o.OrderID * 13 + l.n * 71 - 1) % 500) + 1
WHERE l.n <= 2 + (o.OrderID % 3);
GO

-- Useful indexes for practice and query performance experiments
CREATE INDEX IX_Orders_CustomerID ON dbo.Orders(CustomerID);
CREATE INDEX IX_Orders_OrderDate ON dbo.Orders(OrderDate);
CREATE INDEX IX_OrderItems_OrderID ON dbo.OrderItems(OrderID);
CREATE INDEX IX_OrderItems_ProductID ON dbo.OrderItems(ProductID);
CREATE INDEX IX_Products_CategoryID ON dbo.Products(CategoryID);
GO

-- Validation: expected Orders count = 50,000
SELECT 'Customers' AS TableName, COUNT_BIG(*) AS RowCount FROM dbo.Customers
UNION ALL SELECT 'Categories', COUNT_BIG(*) FROM dbo.Categories
UNION ALL SELECT 'Products', COUNT_BIG(*) FROM dbo.Products
UNION ALL SELECT 'Orders', COUNT_BIG(*) FROM dbo.Orders
UNION ALL SELECT 'OrderItems', COUNT_BIG(*) FROM dbo.OrderItems;
GO

-- First look at the data
SELECT TOP (20)
    o.OrderID, o.OrderDate, c.FirstName, c.LastName,
    p.ProductName, oi.Quantity, oi.UnitPrice, oi.DiscountPct, oi.LineTotal,
    o.OrderStatus, o.SalesChannel
FROM dbo.Orders o
JOIN dbo.Customers c ON c.CustomerID = o.CustomerID
JOIN dbo.OrderItems oi ON oi.OrderID = o.OrderID
JOIN dbo.Products p ON p.ProductID = oi.ProductID
ORDER BY o.OrderID, oi.OrderItemID;
GO

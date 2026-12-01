
/*
============================================================
PROJECT: E-Commerce Sales Analysis
DATABASE: SalesPractice
PLATFORM: Microsoft SQL Server
LANGUAGE: T-SQL

DESCRIPTION:
This project contains practical SQL exercises designed
to analyze an e-commerce database.

LEVEL 1:
SQL Fundamentals — SELECT, FROM, TOP, ORDER BY

OBJECTIVE:
Practice retrieving specific data, limiting query results,
and sorting records.

AUTHOR: Nassim
============================================================
*/

USE SalesPractice;
GO

/*
============================================================
LEVEL 1 — SELECT, FROM, TOP (Questions 1–6)
============================================================

Topics:
- Selecting all columns
- Selecting specific columns
- Limiting results with TOP
- Sorting records with ORDER BY
- Ascending and descending order
============================================================
*/

-- Q1. Display every column from dbo.Orders.

SELECT *
FROM dbo.Orders;
GO


-- Q2. Display OrderID, OrderDate, and OrderStatus.

SELECT
    OrderID,
    OrderDate,
    OrderStatus
FROM dbo.Orders;
GO


-- Q3. Display the first 20 orders by order date (oldest first).

SELECT TOP (20) *
FROM dbo.Orders
ORDER BY OrderDate ASC, OrderID ASC;
GO


-- Q4. Display 15 customers with their basic information.

SELECT TOP (15)
    CustomerID,
    FirstName,
    LastName,
    Country
FROM dbo.Customers
ORDER BY CustomerID ASC;
GO


-- Q5. Display product names, prices, and active status.

SELECT
    ProductName,
    UnitPrice,
    IsActive
FROM dbo.Products;
GO


-- Q6. Return the 10 most recently dated orders.

SELECT TOP (10) *
FROM dbo.Orders
ORDER BY OrderDate DESC, OrderID DESC;
GO

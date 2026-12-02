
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


/*
============================================================
LEVEL 2 — DATA FILTERING WITH WHERE (Questions 7–14)
============================================================

OBJECTIVE:
Retrieve specific records from database tables by applying
filtering conditions based on business requirements.

CONCEPTS:
- WHERE clause
- Equality operator (=)
- Comparison operators (>, >=)
- Logical operator (AND)
- Date filtering
- Inclusive and exclusive date boundaries

============================================================
*/


-- Q7. Find all orders shipped to Belgium.
-- BUSINESS PURPOSE: Identify orders delivered to a specific country.
-- CONCEPT: WHERE with equality operator (=).

SELECT *
FROM dbo.Orders
WHERE ShippingCountry = 'Belgium';
GO


-- Q8. Find all orders with status 'Cancelled'.
-- BUSINESS PURPOSE: Identify cancelled orders for operational analysis.
-- CONCEPT: Filtering records using a text condition.

SELECT *
FROM dbo.Orders
WHERE OrderStatus = 'Cancelled';
GO


-- Q9. Find all orders placed through the 'Website' channel.
-- BUSINESS PURPOSE: Analyze orders originating from the website.
-- CONCEPT: Filtering by sales channel.

SELECT *
FROM dbo.Orders
WHERE SalesChannel = 'Website';
GO


-- Q10. Find orders shipped to Belgium with status 'Delivered'.
-- BUSINESS PURPOSE: Identify successfully delivered orders for Belgium.
-- CONCEPT: AND requires both conditions to be TRUE.

SELECT *
FROM dbo.Orders
WHERE ShippingCountry = 'Belgium'
  AND OrderStatus = 'Delivered';
GO


-- Q11. Find orders placed on or after January 1, 2025.
-- BUSINESS PURPOSE: Retrieve recent orders for reporting or analysis.
-- CONCEPT: Greater-than-or-equal operator (>=).

SELECT *
FROM dbo.Orders
WHERE OrderDate >= '2025-01-01';
GO


-- Q12. Find orders placed during calendar year 2024.
-- BUSINESS PURPOSE: Retrieve all orders belonging to the 2024 reporting year.
-- CONCEPT: Start-inclusive and end-exclusive date filtering.
-- NOTE: This approach also handles datetime values containing time.

SELECT *
FROM dbo.Orders
WHERE OrderDate >= '2024-01-01'
  AND OrderDate < '2025-01-01';
GO


-- Q13. Find products with a unit price greater than 100.
-- BUSINESS PURPOSE: Identify high-priced products.
-- CONCEPT: Greater-than operator (>).

SELECT *
FROM dbo.Products
WHERE UnitPrice > 100;
GO


-- Q14. Find customers whose recorded country is Luxembourg.
-- BUSINESS PURPOSE: Retrieve customers registered in Luxembourg.
-- CONCEPT: Filtering customer records by country.

SELECT *
FROM dbo.Customers
WHERE Country = 'Luxembourg';
GO


/*
============================================================
END OF LEVEL 2 — DATA FILTERING
============================================================
*/

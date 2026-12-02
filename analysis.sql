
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


/*
============================================================
LEVEL 3 — ORDER BY AND DISTINCT (Questions 15–19)
============================================================

OBJECTIVE:
Retrieve unique values and organize query results
using sorting techniques.

CONCEPTS:
- DISTINCT
- ORDER BY
- ASC (Ascending)
- DESC (Descending)
- TOP combined with ORDER BY
- Multi-column sorting

============================================================
*/


-- Q15. List all distinct shipping countries in dbo.Orders.
-- BUSINESS PURPOSE: Identify all countries receiving customer orders.
-- CONCEPT: DISTINCT removes duplicate values.
-- NOTE: ORDER BY ASC displays countries alphabetically.

SELECT DISTINCT ShippingCountry
FROM dbo.Orders
ORDER BY ShippingCountry ASC;
GO


-- Q16. List all distinct sales channels.
-- BUSINESS PURPOSE: Identify the different channels generating orders.
-- CONCEPT: DISTINCT retrieves unique values.
-- NOTE: ORDER BY ASC makes the result easier to read.

SELECT DISTINCT SalesChannel
FROM dbo.Orders
ORDER BY SalesChannel ASC;
GO


-- Q17. Display the 20 most expensive products, highest price first.
-- BUSINESS PURPOSE: Identify the highest-priced products in the catalog.
-- CONCEPT: TOP limits results and ORDER BY DESC sorts prices.
-- NOTE: ProductID provides a secondary sort when prices are identical.

SELECT TOP (20) *
FROM dbo.Products
ORDER BY UnitPrice DESC, ProductID DESC;
GO


-- Q18. Display the 10 oldest orders, earliest date first.
-- BUSINESS PURPOSE: Identify the earliest orders recorded in the system.
-- CONCEPT: TOP combined with ORDER BY ASC.
-- NOTE: OrderID provides a secondary sort when dates are identical.

SELECT TOP (10) *
FROM dbo.Orders
ORDER BY OrderDate ASC, OrderID ASC;
GO


-- Q19. Display orders sorted by shipping country alphabetically
-- and then by order date, newest first.
-- BUSINESS PURPOSE: Organize orders by destination and identify
-- the most recent orders within each country.
-- CONCEPT: Multi-column sorting with different sort directions.
-- NOTE: OrderID DESC provides a deterministic secondary sort.

SELECT *
FROM dbo.Orders
ORDER BY
    ShippingCountry ASC,
    OrderDate DESC,
    OrderID DESC;
GO


/*
============================================================
END OF LEVEL 3 — ORDER BY AND DISTINCT
============================================================
*/


-- ============================================================
-- LEVEL 4 — GROUP BY (Questions 20–25)
-- ============================================================

-- 20. Count the number of orders per shipping country.
-- BUSINESS PURPOSE: Identify countries generating the most orders.
-- CONCEPT: GROUP BY, COUNT(*).
-- NOTE: Each country produces one result row.

SELECT
    ShippingCountry,
    COUNT(*) AS TotalOrders
FROM dbo.Orders
GROUP BY ShippingCountry
ORDER BY TotalOrders DESC;
GO


-- 21. Count orders per status.
-- BUSINESS PURPOSE: Monitor order fulfillment and cancellation levels.
-- CONCEPT: GROUP BY, COUNT(*).
-- NOTE: Each distinct order status produces one result row.

SELECT
    OrderStatus,
    COUNT(*) AS TotalOrders
FROM dbo.Orders
GROUP BY OrderStatus
ORDER BY TotalOrders DESC;
GO


-- 22. Count orders per sales channel.
-- BUSINESS PURPOSE: Compare order volume across sales channels.
-- CONCEPT: GROUP BY, COUNT(*).
-- NOTE: Each sales channel produces one result row.

SELECT
    SalesChannel,
    COUNT(*) AS TotalOrders
FROM dbo.Orders
GROUP BY SalesChannel
ORDER BY TotalOrders DESC;
GO


-- 23. Count orders per year.
-- BUSINESS PURPOSE: Analyze annual order volume and business growth.
-- CONCEPT: YEAR(), GROUP BY, COUNT(*).
-- NOTE: YEAR() extracts the year from OrderDate.

SELECT
    YEAR(OrderDate) AS OrderYear,
    COUNT(*) AS TotalOrders
FROM dbo.Orders
GROUP BY YEAR(OrderDate)
ORDER BY OrderYear ASC;
GO


-- 24. Calculate the average product unit price per category.
-- BUSINESS PURPOSE: Compare average product prices across categories.
-- CONCEPT: GROUP BY, AVG().
-- NOTE: AVG() calculates the arithmetic mean of non-NULL prices.

SELECT
    CategoryID,
    AVG(UnitPrice) AS AverageUnitPrice
FROM dbo.Products
GROUP BY CategoryID
ORDER BY AverageUnitPrice DESC;
GO


-- 25. For each shipping country, calculate the number of orders
-- and the earliest and latest order dates.
-- BUSINESS PURPOSE: Understand order volume and ordering history by country.
-- CONCEPT: GROUP BY, COUNT(), MIN(), MAX().
-- NOTE: MIN() and MAX() return the earliest and latest dates.

SELECT
    ShippingCountry,
    COUNT(*) AS TotalOrders,
    MIN(OrderDate) AS EarliestOrderDate,
    MAX(OrderDate) AS LatestOrderDate
FROM dbo.Orders
GROUP BY ShippingCountry
ORDER BY TotalOrders DESC;
GO

/*
============================================================
END OF LEVEL 4 — GROUP BY
============================================================
*/


-- ============================================================
-- LEVEL 5 — HAVING AND COMBINED CLAUSES (Questions 26–30)
-- ============================================================

-- 26. Show shipping countries with more than 5,000 orders.
-- BUSINESS PURPOSE: Identify countries with significant order volume.
-- CONCEPT: GROUP BY, HAVING, COUNT().
-- NOTE: HAVING filters groups after aggregation.

SELECT
    ShippingCountry,
    COUNT(*) AS TotalOrders
FROM dbo.Orders
GROUP BY ShippingCountry
HAVING COUNT(*) > 5000
ORDER BY TotalOrders DESC;
GO


-- 27. Show order statuses with at least 5,000 orders.
-- BUSINESS PURPOSE: Monitor the distribution of order statuses.
-- CONCEPT: GROUP BY, HAVING, COUNT().
-- NOTE: >= includes groups with exactly 5,000 orders.

SELECT
    OrderStatus,
    COUNT(*) AS TotalOrders
FROM dbo.Orders
GROUP BY OrderStatus
HAVING COUNT(*) >= 5000
ORDER BY TotalOrders DESC;
GO


-- 28. Show sales channels with fewer than 13,000 orders.
-- BUSINESS PURPOSE: Identify sales channels with lower order volumes.
-- CONCEPT: GROUP BY, HAVING, COUNT().
-- NOTE: < excludes groups with exactly 13,000 orders.

SELECT
    SalesChannel,
    COUNT(*) AS TotalOrders
FROM dbo.Orders
GROUP BY SalesChannel
HAVING COUNT(*) < 13000
ORDER BY TotalOrders ASC;
GO


-- 29. Show product categories whose average product price
-- is greater than 100.
-- BUSINESS PURPOSE: Identify categories with higher average prices.
-- CONCEPT: GROUP BY, HAVING, AVG().
-- NOTE: AVG() ignores NULL prices.

SELECT
    CategoryID,
    AVG(UnitPrice) AS AveragePrice
FROM dbo.Products
GROUP BY CategoryID
HAVING AVG(UnitPrice) > 100
ORDER BY AveragePrice DESC;
GO


-- 30. Return the three shipping countries with the highest
-- number of orders.
-- BUSINESS PURPOSE: Identify the company's three largest markets
-- by order volume.
-- CONCEPT: TOP, GROUP BY, COUNT(), ORDER BY.
-- NOTE: DESC sorts highest to lowest; TOP (3) returns three rows.

SELECT TOP (3)
    ShippingCountry,
    COUNT(*) AS TotalOrders
FROM dbo.Orders
GROUP BY ShippingCountry
ORDER BY TotalOrders DESC, ShippingCountry ASC;
GO

/*
============================================================
END OF LEVEL 5 — HAVING AND COMBINED CLAUSE
============================================================
*/


-- ============================================================
-- SQL INTERVIEW FUNDAMENTALS
-- Questions 1–10
-- Project: E-Commerce Sales Analysis
-- Database: SalesPractice
-- ============================================================


-- 1. What is the difference between WHERE and HAVING?
--
-- BUSINESS PURPOSE: Understand how to filter raw data
-- and aggregated business results.
-- CONCEPT: WHERE, HAVING, GROUP BY.
-- NOTE: WHERE filters individual rows before grouping.
-- HAVING filters groups after aggregation.
--
-- FINAL ANSWER:
-- WHERE filters individual rows before GROUP BY.
-- HAVING filters aggregated groups after GROUP BY.


-- 2. Why does a query using COUNT(*) with a condition
-- on the count usually need HAVING rather than WHERE?
--
-- BUSINESS PURPOSE: Filter countries or categories based
-- on their total order or product volume.
-- CONCEPT: Aggregate functions, GROUP BY, HAVING.
-- NOTE: WHERE cannot filter an aggregate result at its
-- logical processing stage.
--
-- FINAL ANSWER:
-- COUNT(*) is an aggregate function.
-- HAVING filters the result of aggregation, whereas
-- WHERE filters rows before aggregation.


-- 3. What is the difference between DISTINCT and GROUP BY?
--
-- BUSINESS PURPOSE: Identify unique business values
-- and calculate statistics for each group.
-- CONCEPT: DISTINCT, GROUP BY, aggregate functions.
-- NOTE: Both can produce unique values, but GROUP BY
-- is commonly used with aggregate functions.
--
-- FINAL ANSWER:
-- DISTINCT removes duplicate rows from the result.
-- GROUP BY groups rows based on one or more columns
-- and allows aggregate calculations for each group.


-- 4. If you use TOP (10) without ORDER BY,
-- can you guarantee which 10 rows SQL Server returns?
--
-- BUSINESS PURPOSE: Ensure reliable and predictable
-- results when retrieving a limited number of records.
-- CONCEPT: TOP, ORDER BY.
-- NOTE: TOP without ORDER BY does not guarantee
-- which rows will be returned.
--
-- FINAL ANSWER:
-- No. Without ORDER BY, SQL Server does not guarantee
-- which 10 rows will be returned.
-- Use ORDER BY to define the required sorting.


-- 5. What is the difference between coding order
-- and logical execution order?
--
-- BUSINESS PURPOSE: Understand how SQL queries are
-- processed and troubleshoot query logic.
-- CONCEPT: SQL query structure, logical processing order.
-- NOTE: SQL clauses are written in a different order
-- from their logical processing order.
--
-- FINAL ANSWER:
-- Coding order is the order in which SQL clauses
-- are written in a query.
-- Logical execution order is the conceptual order
-- in which SQL Server processes those clauses.


-- 6. Put these clauses in logical execution order:
-- SELECT, FROM, WHERE, GROUP BY, HAVING, ORDER BY, TOP.
--
-- BUSINESS PURPOSE: Understand the sequence of
-- filtering, grouping, aggregation and sorting.
-- CONCEPT: SQL logical query processing.
-- NOTE: This is the simplified logical order
-- for the clauses listed in this question.
--
-- FINAL ANSWER:
-- 1. FROM
-- 2. WHERE
-- 3. GROUP BY
-- 4. HAVING
-- 5. SELECT
-- 6. ORDER BY
-- 7. TOP


-- 7. Why should a date filter for all of 2024 usually use
-- >= '2024-01-01' AND < '2025-01-01'?
--
-- BUSINESS PURPOSE: Retrieve all records belonging
-- to a specific calendar year.
-- CONCEPT: Date filtering, comparison operators.
-- NOTE: The exclusive upper boundary includes all times
-- on December 31, even when OrderDate contains a time.
--
-- FINAL ANSWER:
-- >= '2024-01-01' includes January 1, 2024.
-- < '2025-01-01' excludes January 1, 2025.
-- This ensures the complete year is included,
-- including records with time values.


-- 8. What is the difference between COUNT(*)
-- and COUNT(column_name) when NULL values exist?
--
-- BUSINESS PURPOSE: Count all records and identify
-- records with missing information.
-- CONCEPT: COUNT(), NULL handling.
-- NOTE: COUNT(column_name) ignores NULL values
-- in that specific column.
--
-- FINAL ANSWER:
-- COUNT(*) counts all rows, including rows containing NULL.
-- COUNT(column_name) counts only rows where that
-- particular column is NOT NULL.


-- 9. Can you select a normal column that is neither
-- grouped nor aggregated in a grouped query? Explain.
--
-- BUSINESS PURPOSE: Produce accurate grouped reports
-- without ambiguous column values.
-- CONCEPT: GROUP BY, aggregate functions.
-- NOTE: Every selected expression must be compatible
-- with the grouping rules.
--
-- FINAL ANSWER:
-- No, not in a standard grouped query.
-- Every selected column must either appear in GROUP BY
-- or be used inside an aggregate function.
-- Otherwise, SQL Server cannot determine which value
-- to return for each group.


-- 10. A manager asks for the top five countries
-- by order volume. Which clauses would you use,
-- and in what order would SQL logically process them?
--
-- BUSINESS PURPOSE: Identify the five largest markets
-- based on total order volume.
-- CONCEPT: TOP, GROUP BY, COUNT(), ORDER BY.
-- NOTE: ORDER BY DESC sorts the largest order counts first.
-- TOP (5) limits the final result to five rows.
--
-- FINAL ANSWER:
-- Required clauses:
-- FROM, GROUP BY, SELECT, ORDER BY, TOP.
--
-- Simplified logical processing order:
-- 1. FROM
-- 2. GROUP BY
-- 3. SELECT
-- 4. ORDER BY
-- 5. TOP
--
-- PRACTICAL SQL EXAMPLE:

SELECT TOP (5)
    ShippingCountry,
    COUNT(*) AS TotalOrders
FROM dbo.Orders
GROUP BY ShippingCountry
ORDER BY TotalOrders DESC, ShippingCountry ASC;
GO


-- ============================================================
-- END OF SQL INTERVIEW FUNDAMENTALS
-- ============================================================

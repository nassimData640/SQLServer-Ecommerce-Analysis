# E-Commerce Sales Analysis — SQL Server

## 📌 Project Overview

This project is a hands-on SQL Server practice project focused on analyzing an e-commerce database using SQL.

The objective is to develop strong SQL fundamentals by solving practical business questions related to customers, products, orders, and sales performance.

This project is part of my Data Engineering learning journey, with a focus on building practical SQL skills and preparing for Junior Data Engineer opportunities.

## 🛠️ Technologies

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- T-SQL
- Git & GitHub

## 🗄️ Database Structure

The project uses an e-commerce database with the following tables:

| Table | Description |
|---|---|
| `Customers` | Customer information |
| `Categories` | Product categories |
| `Products` | Product information and prices |
| `Orders` | Customer orders and shipping information |
| `OrderItems` | Items included in each order |

## 🎯 Learning Objectives

The project contains 30 practical SQL exercises organized into five levels.

### Level 1 — SELECT, FROM, TOP

Questions 1–6

- Retrieving all columns and selected columns
- Limiting query results with TOP
- Selecting the most recent records

### Level 2 — WHERE

Questions 7–14

- Filtering records
- Filtering by country and order status
- Filtering by sales channel
- Date filtering and date ranges
- Filtering numerical values

### Level 3 — ORDER BY and DISTINCT

Questions 15–19

- Removing duplicate values
- Sorting records
- Sorting by multiple columns
- Finding the most expensive products
- Finding the oldest orders

### Level 4 — GROUP BY

Questions 20–25

- Counting orders
- Grouping by country, status, and sales channel
- Grouping by year
- Calculating average product prices
- Using aggregate functions such as COUNT, MIN, MAX, and AVG

### Level 5 — HAVING and Combined Clauses

Questions 26–30

- Filtering aggregated results
- Understanding the difference between WHERE and HAVING
- Combining GROUP BY, HAVING, ORDER BY, and TOP
- Identifying countries with the highest order volume

## 💼 SQL Interview Preparation

In addition to practical exercises, this project includes 10 interview-style questions to strengthen my understanding of SQL concepts.

Topics covered:

1. Difference between WHERE and HAVING.
2. Filtering aggregated results using HAVING.
3. Difference between DISTINCT and GROUP BY.
4. Understanding TOP without ORDER BY.
5. SQL coding order versus logical execution order.
6. Logical execution order of SQL clauses.
7. Correct date filtering using inclusive and exclusive boundaries.
8. Difference between COUNT(*) and COUNT(column_name).
9. Selecting columns in grouped queries.
10. Solving a business problem involving the top five countries by order volume.

## 📂 Project Structure

```text
SQLServer-Ecommerce-Analysis/
│
├── README.md
│
├── analysis.sql
│
├── salesPractice.sql
│
└── .gitignore
```

## 🚀 How to Run the Project

1. Install Microsoft SQL Server.
2. Install SQL Server Management Studio (SSMS).
3. Open SSMS and connect to your SQL Server instance.
4. Make sure the project database and tables are available.
6. Open `analysis.sql` to review and execute the practice queries.

## 📚 Skills Practiced

- SQL Server fundamentals
- SQL query writing
- Data filtering and sorting
- Data aggregation
- Grouped analysis
- Business-oriented problem solving
- SQL logical query processing
- Git and GitHub project management

## 👨‍💻 Author

**Nassim**

Data Engineering learner focused on SQL Server, Python, Azure, Databricks, and PySpark.

This project represents my practical progress in developing the technical foundations required for a career in Data Engineering.
# SalesDB - SQL Server Analysis

SQL Server practice and analysis project built on the SalesDB database.
This repository contains 70 clean, deduplicated queries covering
core to intermediate SQL concepts used in Data Analyst roles.

## Database Schema

| Table | Description |
|---|---|
| Sales.Customers | Customer details, country and score |
| Sales.Employees | Employee, salary, department and manager |
| Sales.Products | Product, category and price |
| Sales.Orders | Order date, quantity, sales and status |
| Sales.OrdersArchive | Archived orders for comparison |

## Topics Covered

- SELECT, DISTINCT, TOP, ORDER BY, OFFSET-FETCH
- Filtering: WHERE, AND, OR, IN, BETWEEN, LIKE, IS NULL
- JOINs: INNER JOIN, LEFT JOIN, Self Join, Multi-table Join
- Set Operators: UNION, UNION ALL, INTERSECT, EXCEPT
- Row-Level Functions: CONCAT_WS, UPPER, LOWER, LEN, ISNULL, COALESCE
- CASE Statements and Date Functions: YEAR, MONTH, DATEDIFF, DATEADD
- Aggregate Functions: COUNT, SUM, AVG, MIN, MAX
- GROUP BY and HAVING
- Subqueries and CTEs
- Window Functions: ROW_NUMBER, RANK, DENSE_RANK, LAG, LEAD, SUM OVER, AVG OVER

## Key Queries Included

- Customers with no orders
- Employee-Manager hierarchy using Self Join
- Customer retention using INTERSECT and EXCEPT
- Monthly sales trend and Month-over-Month growth using LAG
- Top product per category using DENSE_RANK
- Sales share percentage using SUM OVER
- Running total of sales

## Tools Used

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)

## File

- `SalesDB_SQL_Practice.sql` - All 70 queries in topic-wise order

## Author

Aspiring Data Analyst | Excel | SQL Server
LinkedIn: www.linkedin.com/in/tapryal

/* =========================================================
   SalesDB - SQL Server Practice
   Topics: SELECT to Window Functions
   Tables: Sales.Customers, Sales.Employees, Sales.Products,
           Sales.Orders, Sales.OrdersArchive
   ========================================================= */

USE SalesDB;
GO

/* ---------------------------------------------------------
   1. SELECT BASICS
   --------------------------------------------------------- */

-- Q1. All customers
SELECT * FROM Sales.Customers;

-- Q2. FirstName and Country only
SELECT FirstName, Country FROM Sales.Customers;

-- Q3. Rename column
SELECT Product, Price AS UnitPrice FROM Sales.Products;

-- Q4. Distinct countries
SELECT DISTINCT Country FROM Sales.Customers;

-- Q5. Distinct order status
SELECT DISTINCT OrderStatus FROM Sales.Orders;

-- Q6. Top 3 expensive products
SELECT TOP 3 Product, Price
FROM Sales.Products
ORDER BY Price DESC;

-- Q7. Sort by Country ASC, Score DESC
SELECT * FROM Sales.Customers
ORDER BY Country ASC, Score DESC;

-- Q8. 3 most recent orders
SELECT TOP 3 OrderID, OrderDate, Sales
FROM Sales.Orders
ORDER BY OrderDate DESC;

-- Q9. Calculated column: Salary + 10%
SELECT EmployeeID, FirstName, Salary,
       Salary * 1.10 AS RaisedSalary
FROM Sales.Employees;

-- Q10. Pagination: Orders 4 to 6
SELECT * FROM Sales.Orders
ORDER BY OrderID
OFFSET 3 ROWS FETCH NEXT 3 ROWS ONLY;

/* ---------------------------------------------------------
   2. FILTERING - WHERE
   --------------------------------------------------------- */

-- Q11. Customers from Germany
SELECT * FROM Sales.Customers WHERE Country = 'Germany';

-- Q12. Score greater than 500
SELECT * FROM Sales.Customers WHERE Score > 500;

-- Q13. Germany AND score > 500
SELECT * FROM Sales.Customers
WHERE Country = 'Germany' AND Score > 500;

-- Q14. Germany OR USA
SELECT * FROM Sales.Customers
WHERE Country = 'Germany' OR Country = 'USA';

-- Q15. IN operator
SELECT * FROM Sales.Customers
WHERE Country IN ('Germany', 'USA');

-- Q16. NOT IN
SELECT * FROM Sales.Products
WHERE Category NOT IN ('Clothing');

-- Q17. BETWEEN
SELECT * FROM Sales.Orders
WHERE Sales BETWEEN 20 AND 50;

-- Q18. LIKE: FirstName starts with M
SELECT * FROM Sales.Customers WHERE FirstName LIKE 'M%';

-- Q19. LIKE: FirstName ends with a
SELECT * FROM Sales.Customers WHERE FirstName LIKE '%a';

-- Q20. NULL Score
SELECT * FROM Sales.Customers WHERE Score IS NULL;

-- Q21. NOT NULL LastName
SELECT * FROM Sales.Customers WHERE LastName IS NOT NULL;

-- Q22. Delivered orders in 2025
SELECT * FROM Sales.Orders
WHERE OrderStatus = 'Delivered' AND YEAR(OrderDate) = 2025;

/* ---------------------------------------------------------
   3. JOINS
   --------------------------------------------------------- */

-- Q23. Orders with Customer name
SELECT o.OrderID, c.FirstName, c.Country, o.Sales
FROM Sales.Orders o
INNER JOIN Sales.Customers c ON o.CustomerID = c.CustomerID;

-- Q24. Orders with Product name and Category
SELECT o.OrderID, p.Product, p.Category, o.Quantity, o.Sales
FROM Sales.Orders o
INNER JOIN Sales.Products p ON o.ProductID = p.ProductID;

-- Q25. Orders with Salesperson name
SELECT o.OrderID, e.FirstName AS SalesPerson, o.Sales
FROM Sales.Orders o
INNER JOIN Sales.Employees e ON o.SalesPersonID = e.EmployeeID;

-- Q26. All customers, even with no orders
SELECT c.FirstName, o.OrderID, o.Sales
FROM Sales.Customers c
LEFT JOIN Sales.Orders o ON c.CustomerID = o.CustomerID;

-- Q27. Customers with NO orders
SELECT c.*
FROM Sales.Customers c
LEFT JOIN Sales.Orders o ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;

-- Q28. All products, even if never ordered
SELECT p.Product, o.OrderID
FROM Sales.Products p
LEFT JOIN Sales.Orders o ON p.ProductID = o.ProductID;

-- Q29. Employee with Manager name (Self Join)
SELECT e.FirstName AS Employee, m.FirstName AS Manager
FROM Sales.Employees e
LEFT JOIN Sales.Employees m ON e.ManagerID = m.EmployeeID;

-- Q30. Full order details: Customer + Product + Salesperson
SELECT o.OrderID, c.FirstName AS Customer,
       p.Product, e.FirstName AS SalesPerson, o.Sales
FROM Sales.Orders o
JOIN Sales.Customers c ON o.CustomerID = c.CustomerID
JOIN Sales.Products p ON o.ProductID = p.ProductID
JOIN Sales.Employees e ON o.SalesPersonID = e.EmployeeID;

/* ---------------------------------------------------------
   4. SET OPERATORS
   --------------------------------------------------------- */

-- Q31. All OrderIDs from Orders and Archive (with duplicates)
SELECT OrderID FROM Sales.Orders
UNION ALL
SELECT OrderID FROM Sales.OrdersArchive;

-- Q32. Unique OrderIDs from both
SELECT OrderID FROM Sales.Orders
UNION
SELECT OrderID FROM Sales.OrdersArchive;

-- Q33. Customers in both 2025 and Archive
SELECT CustomerID FROM Sales.Orders
INTERSECT
SELECT CustomerID FROM Sales.OrdersArchive;

-- Q34. New customers in 2025, not in Archive
SELECT CustomerID FROM Sales.Orders
EXCEPT
SELECT CustomerID FROM Sales.OrdersArchive;

/* ---------------------------------------------------------
   5. ROW-LEVEL FUNCTIONS
   --------------------------------------------------------- */

-- Q35. Full name
SELECT CONCAT_WS(' ', FirstName, LastName) AS FullName
FROM Sales.Customers;

-- Q36. UPPER, LOWER, LEN
SELECT UPPER(FirstName) AS UpperName,
       LOWER(Country) AS LowerCountry,
       LEN(FirstName) AS NameLength
FROM Sales.Customers;

-- Q37. Replace NULL Score with 0
SELECT FirstName, ISNULL(Score, 0) AS Score
FROM Sales.Customers;

-- Q38. COALESCE
SELECT FirstName, COALESCE(LastName, 'Unknown') AS LastName
FROM Sales.Customers;

-- Q39. CASE: Score category
SELECT FirstName, Score,
       CASE WHEN Score IS NULL THEN 'No Score'
            WHEN Score >= 800 THEN 'High'
            WHEN Score >= 500 THEN 'Medium'
            ELSE 'Low' END AS ScoreCategory
FROM Sales.Customers;

-- Q40. CASE: Sales category
SELECT OrderID, Sales,
       CASE WHEN Sales >= 50 THEN 'High'
            WHEN Sales >= 20 THEN 'Medium'
            ELSE 'Low' END AS SalesCategory
FROM Sales.Orders;

-- Q41. Date parts
SELECT OrderID, OrderDate,
       YEAR(OrderDate) AS OrderYear,
       MONTH(OrderDate) AS OrderMonth,
       DAY(OrderDate) AS OrderDay
FROM Sales.Orders;

-- Q42. Shipping days
SELECT OrderID,
       DATEDIFF(DAY, OrderDate, ShipDate) AS ShipDays
FROM Sales.Orders;

-- Q43. Add 7 days to OrderDate
SELECT OrderID, DATEADD(DAY, 7, OrderDate) AS ExpectedDate
FROM Sales.Orders;

-- Q44. Round and Absolute
SELECT ROUND(AVG(Sales * 1.0), 2) AS AvgSales FROM Sales.Orders;

/* ---------------------------------------------------------
   6. AGGREGATE FUNCTIONS + GROUP BY + HAVING
   --------------------------------------------------------- */

-- Q45. Total orders, total sales, avg sales
SELECT COUNT(*) AS TotalOrders,
       SUM(Sales) AS TotalSales,
       AVG(Sales * 1.0) AS AvgSales,
       MIN(Sales) AS MinSales,
       MAX(Sales) AS MaxSales
FROM Sales.Orders;

-- Q46. Customers per country
SELECT Country, COUNT(*) AS TotalCustomers
FROM Sales.Customers
GROUP BY Country;

-- Q47. Total sales per customer
SELECT CustomerID, COUNT(*) AS Orders, SUM(Sales) AS TotalSales
FROM Sales.Orders
GROUP BY CustomerID;

-- Q48. Total sales per product category
SELECT p.Category, SUM(o.Sales) AS CategorySales
FROM Sales.Orders o
JOIN Sales.Products p ON o.ProductID = p.ProductID
GROUP BY p.Category;

-- Q49. Sales per OrderStatus
SELECT OrderStatus, COUNT(*) AS Orders, SUM(Sales) AS TotalSales
FROM Sales.Orders
GROUP BY OrderStatus;

-- Q50. HAVING: Customers with total sales > 50
SELECT CustomerID, SUM(Sales) AS TotalSales
FROM Sales.Orders
GROUP BY CustomerID
HAVING SUM(Sales) > 50;

-- Q51. HAVING: Countries with avg score > 500
SELECT Country, AVG(Score * 1.0) AS AvgScore
FROM Sales.Customers
GROUP BY Country
HAVING AVG(Score * 1.0) > 500;

-- Q52. Monthly sales 2025
SELECT MONTH(OrderDate) AS OrderMonth, SUM(Sales) AS MonthlySales
FROM Sales.Orders
WHERE YEAR(OrderDate) = 2025
GROUP BY MONTH(OrderDate)
ORDER BY OrderMonth;

/* ---------------------------------------------------------
   7. SUBQUERIES AND CTE
   --------------------------------------------------------- */

-- Q53. Products priced above average price
SELECT * FROM Sales.Products
WHERE Price > (SELECT AVG(Price * 1.0) FROM Sales.Products);

-- Q54. Customers who placed an order
SELECT * FROM Sales.Customers
WHERE CustomerID IN (SELECT CustomerID FROM Sales.Orders);

-- Q55. Customers who never ordered
SELECT * FROM Sales.Customers
WHERE CustomerID NOT IN (SELECT CustomerID FROM Sales.Orders WHERE CustomerID IS NOT NULL);

-- Q56. Highest sale order
SELECT * FROM Sales.Orders
WHERE Sales = (SELECT MAX(Sales) FROM Sales.Orders);

-- Q57. CTE: Customer total sales
WITH CustomerSales AS (
    SELECT CustomerID, SUM(Sales) AS TotalSales
    FROM Sales.Orders GROUP BY CustomerID
)
SELECT * FROM CustomerSales WHERE TotalSales > 50;

-- Q58. CTE: Monthly sales
WITH Monthly AS (
    SELECT MONTH(OrderDate) AS OrderMonth, SUM(Sales) AS MonthlySales
    FROM Sales.Orders WHERE YEAR(OrderDate) = 2025
    GROUP BY MONTH(OrderDate)
)
SELECT * FROM Monthly ORDER BY OrderMonth;

/* ---------------------------------------------------------
   8. WINDOW FUNCTIONS
   --------------------------------------------------------- */

-- Q59. Total sales with each order (SUM OVER)
SELECT OrderID, Sales,
       SUM(Sales) OVER () AS TotalSales
FROM Sales.Orders;

-- Q60. Running total by OrderDate
SELECT OrderID, OrderDate, Sales,
       SUM(Sales) OVER (ORDER BY OrderDate) AS RunningTotal
FROM Sales.Orders;

-- Q61. Sales share % of total
SELECT OrderID, Sales,
       ROUND(Sales * 100.0 / SUM(Sales) OVER (), 2) AS SalesSharePct
FROM Sales.Orders;

-- Q62. ROW_NUMBER per customer
SELECT CustomerID, OrderID, Sales,
       ROW_NUMBER() OVER (PARTITION BY CustomerID ORDER BY Sales DESC) AS Rn
FROM Sales.Orders;

-- Q63. RANK customers by total sales
SELECT CustomerID, SUM(Sales) AS TotalSales,
       RANK() OVER (ORDER BY SUM(Sales) DESC) AS SalesRank
FROM Sales.Orders
GROUP BY CustomerID;

-- Q64. DENSE_RANK products by price
SELECT Product, Category, Price,
       DENSE_RANK() OVER (ORDER BY Price DESC) AS PriceRank
FROM Sales.Products;

-- Q65. Top product per category
WITH Ranked AS (
    SELECT p.Category, p.Product, SUM(o.Sales) AS TotalSales,
           DENSE_RANK() OVER (PARTITION BY p.Category ORDER BY SUM(o.Sales) DESC) AS Rnk
    FROM Sales.Orders o
    JOIN Sales.Products p ON o.ProductID = p.ProductID
    GROUP BY p.Category, p.Product
)
SELECT * FROM Ranked WHERE Rnk = 1;

-- Q66. LAG: Previous order sales
SELECT OrderID, OrderDate, Sales,
       LAG(Sales) OVER (ORDER BY OrderDate) AS PrevSales
FROM Sales.Orders;

-- Q67. LEAD: Next order sales
SELECT OrderID, OrderDate, Sales,
       LEAD(Sales) OVER (ORDER BY OrderDate) AS NextSales
FROM Sales.Orders;

-- Q68. MoM growth using LAG + CTE
WITH Monthly AS (
    SELECT MONTH(OrderDate) AS OrderMonth, SUM(Sales) AS MonthlySales
    FROM Sales.Orders WHERE YEAR(OrderDate) = 2025
    GROUP BY MONTH(OrderDate)
)
SELECT OrderMonth, MonthlySales,
       LAG(MonthlySales) OVER (ORDER BY OrderMonth) AS PrevMonthSales,
       ROUND((MonthlySales - LAG(MonthlySales) OVER (ORDER BY OrderMonth)) * 100.0
             / NULLIF(LAG(MonthlySales) OVER (ORDER BY OrderMonth), 0), 2) AS MoM_GrowthPct
FROM Monthly;

-- Q69. AVG sales per customer with each order
SELECT CustomerID, OrderID, Sales,
       AVG(Sales * 1.0) OVER (PARTITION BY CustomerID) AS AvgCustomerSales
FROM Sales.Orders;

-- Q70. First and last order date per customer
SELECT CustomerID, OrderID, OrderDate,
       MIN(OrderDate) OVER (PARTITION BY CustomerID) AS FirstOrder,
       MAX(OrderDate) OVER (PARTITION BY CustomerID) AS LastOrder
FROM Sales.Orders;

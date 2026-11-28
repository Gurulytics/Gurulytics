/*
Project: SQL Business Analytics
Purpose: Answer business questions using SQL Server T-SQL.

Revenue convention:
- Only Completed orders contribute to revenue.
- Revenue = Quantity * UnitPrice.
*/

-- 1. Executive KPIs
WITH OrderRevenue AS
(
    SELECT
        o.OrderID,
        SUM(oi.Quantity * oi.UnitPrice) AS OrderRevenue
    FROM dbo.Orders AS o
    INNER JOIN dbo.OrderItems AS oi
        ON oi.OrderID = o.OrderID
    WHERE o.OrderStatus = 'Completed'
    GROUP BY o.OrderID
)
SELECT
    COUNT(*) AS CompletedOrders,
    SUM(OrderRevenue) AS TotalRevenue,
    CAST(AVG(OrderRevenue * 1.0) AS DECIMAL(12,2)) AS AverageOrderValue
FROM OrderRevenue;


-- 2. Monthly revenue and month-over-month change
WITH MonthlyRevenue AS
(
    SELECT
        DATEFROMPARTS(YEAR(o.OrderDate), MONTH(o.OrderDate), 1) AS RevenueMonth,
        SUM(oi.Quantity * oi.UnitPrice) AS Revenue
    FROM dbo.Orders AS o
    INNER JOIN dbo.OrderItems AS oi
        ON oi.OrderID = o.OrderID
    WHERE o.OrderStatus = 'Completed'
    GROUP BY DATEFROMPARTS(YEAR(o.OrderDate), MONTH(o.OrderDate), 1)
),
RevenueWithPreviousMonth AS
(
    SELECT
        RevenueMonth,
        Revenue,
        LAG(Revenue) OVER (ORDER BY RevenueMonth) AS PreviousMonthRevenue
    FROM MonthlyRevenue
)
SELECT
    RevenueMonth,
    Revenue,
    PreviousMonthRevenue,
    CAST(
        100.0 * (Revenue - PreviousMonthRevenue)
        / NULLIF(PreviousMonthRevenue, 0)
        AS DECIMAL(10,2)
    ) AS MoMRevenueChangePct
FROM RevenueWithPreviousMonth
ORDER BY RevenueMonth;


-- 3. Revenue by product category
SELECT
    p.Category,
    SUM(oi.Quantity * oi.UnitPrice) AS Revenue,
    SUM(oi.Quantity) AS UnitsSold,
    COUNT(DISTINCT o.OrderID) AS Orders
FROM dbo.Orders AS o
INNER JOIN dbo.OrderItems AS oi ON oi.OrderID = o.OrderID
INNER JOIN dbo.Products AS p ON p.ProductID = oi.ProductID
WHERE o.OrderStatus = 'Completed'
GROUP BY p.Category
ORDER BY Revenue DESC;


-- 4. Top 5 products by revenue
WITH ProductPerformance AS
(
    SELECT
        p.ProductID,
        p.ProductName,
        p.Category,
        SUM(oi.Quantity * oi.UnitPrice) AS Revenue,
        SUM(oi.Quantity) AS UnitsSold
    FROM dbo.Orders AS o
    INNER JOIN dbo.OrderItems AS oi ON oi.OrderID = o.OrderID
    INNER JOIN dbo.Products AS p ON p.ProductID = oi.ProductID
    WHERE o.OrderStatus = 'Completed'
    GROUP BY p.ProductID, p.ProductName, p.Category
),
RankedProducts AS
(
    SELECT *,
        DENSE_RANK() OVER (ORDER BY Revenue DESC) AS RevenueRank
    FROM ProductPerformance
)
SELECT ProductID, ProductName, Category, Revenue, UnitsSold, RevenueRank
FROM RankedProducts
WHERE RevenueRank <= 5
ORDER BY RevenueRank, ProductName;


-- 5. Customer lifetime value within this sample
WITH CustomerRevenue AS
(
    SELECT
        c.CustomerID,
        c.CustomerName,
        c.CustomerSegment,
        COUNT(DISTINCT o.OrderID) AS CompletedOrders,
        SUM(oi.Quantity * oi.UnitPrice) AS LifetimeRevenue,
        MIN(o.OrderDate) AS FirstOrderDate,
        MAX(o.OrderDate) AS LatestOrderDate
    FROM dbo.Customers AS c
    INNER JOIN dbo.Orders AS o ON o.CustomerID = c.CustomerID
    INNER JOIN dbo.OrderItems AS oi ON oi.OrderID = o.OrderID
    WHERE o.OrderStatus = 'Completed'
    GROUP BY c.CustomerID, c.CustomerName, c.CustomerSegment
)
SELECT
    CustomerID,
    CustomerName,
    CustomerSegment,
    CompletedOrders,
    LifetimeRevenue,
    CAST(LifetimeRevenue / NULLIF(CompletedOrders * 1.0, 0) AS DECIMAL(12,2)) AS CustomerAOV,
    FirstOrderDate,
    LatestOrderDate,
    CASE WHEN CompletedOrders > 1 THEN 'Repeat' ELSE 'One-time' END AS PurchaseType
FROM CustomerRevenue
ORDER BY LifetimeRevenue DESC;


-- 6. Repeat-purchase summary
WITH CustomerOrderCounts AS
(
    SELECT
        c.CustomerID,
        COUNT(DISTINCT o.OrderID) AS CompletedOrders
    FROM dbo.Customers AS c
    LEFT JOIN dbo.Orders AS o
        ON o.CustomerID = c.CustomerID
       AND o.OrderStatus = 'Completed'
    GROUP BY c.CustomerID
)
SELECT
    COUNT(*) AS CustomersWithOrWithoutOrders,
    SUM(CASE WHEN CompletedOrders > 1 THEN 1 ELSE 0 END) AS RepeatCustomers,
    SUM(CASE WHEN CompletedOrders = 1 THEN 1 ELSE 0 END) AS OneTimeCustomers,
    SUM(CASE WHEN CompletedOrders = 0 THEN 1 ELSE 0 END) AS CustomersWithoutCompletedOrders,
    CAST(
        100.0 * SUM(CASE WHEN CompletedOrders > 1 THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS RepeatCustomerRatePct
FROM CustomerOrderCounts;


-- 7. Order-level detail with customer and calculated order value
SELECT
    o.OrderID,
    o.OrderDate,
    c.CustomerName,
    c.CustomerSegment,
    SUM(oi.Quantity * oi.UnitPrice) AS OrderValue
FROM dbo.Orders AS o
INNER JOIN dbo.Customers AS c ON c.CustomerID = o.CustomerID
INNER JOIN dbo.OrderItems AS oi ON oi.OrderID = o.OrderID
WHERE o.OrderStatus = 'Completed'
GROUP BY o.OrderID, o.OrderDate, c.CustomerName, c.CustomerSegment
ORDER BY o.OrderDate, o.OrderID;


-- 8. Product revenue contribution within each category
WITH CategoryProductRevenue AS
(
    SELECT
        p.Category,
        p.ProductID,
        p.ProductName,
        SUM(oi.Quantity * oi.UnitPrice) AS ProductRevenue
    FROM dbo.Orders AS o
    INNER JOIN dbo.OrderItems AS oi ON oi.OrderID = o.OrderID
    INNER JOIN dbo.Products AS p ON p.ProductID = oi.ProductID
    WHERE o.OrderStatus = 'Completed'
    GROUP BY p.Category, p.ProductID, p.ProductName
)
SELECT
    Category,
    ProductName,
    ProductRevenue,
    CAST(
        100.0 * ProductRevenue
        / NULLIF(SUM(ProductRevenue) OVER (PARTITION BY Category), 0)
        AS DECIMAL(10,2)
    ) AS CategoryRevenueSharePct
FROM CategoryProductRevenue
ORDER BY Category, ProductRevenue DESC;

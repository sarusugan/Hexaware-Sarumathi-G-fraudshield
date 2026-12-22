/*
Day 8 Set 3 - Tasks 2, 3 and 4
Task 2: correlated subquery - products with stock below category average.
Task 3: CTE + ROW_NUMBER/PARTITION BY - top three products by sales per category.
Task 4: LEAD/LAG - month-on-month sales change per product.
*/
USE RetailInventoryReservationLab;
GO

/* TASK 2: Correlated subquery */
SELECT
    p.ProductID,
    p.ProductName,
    c.CategoryName,
    p.StockQuantity,
    CAST(
      (SELECT AVG(CAST(p2.StockQuantity AS DECIMAL(18,2)))
       FROM dbo.Product AS p2
       WHERE p2.CategoryID=p.CategoryID)
      AS DECIMAL(10,2)
    ) AS CategoryAverageStock
FROM dbo.Product AS p
JOIN dbo.Category AS c ON c.CategoryID=p.CategoryID
WHERE p.StockQuantity <
    (SELECT AVG(CAST(p2.StockQuantity AS DECIMAL(18,2)))
     FROM dbo.Product AS p2
     WHERE p2.CategoryID=p.CategoryID)
ORDER BY c.CategoryName,p.StockQuantity;
GO

/* TASK 3: Top 3 products by total quantity sold within each category */
;WITH ProductSales AS
(
    SELECT
        p.ProductID,
        p.ProductName,
        p.CategoryID,
        c.CategoryName,
        SUM(ol.Quantity) AS UnitsSold,
        SUM(ol.Quantity*ol.UnitPrice) AS SalesRevenue
    FROM dbo.Product p
    JOIN dbo.Category c ON c.CategoryID=p.CategoryID
    LEFT JOIN dbo.OrderLine ol ON ol.ProductID=p.ProductID
    LEFT JOIN dbo.SalesOrder so ON so.OrderID=ol.OrderID AND so.OrderStatus='PAID'
    GROUP BY p.ProductID,p.ProductName,p.CategoryID,c.CategoryName
),
RankedProducts AS
(
    SELECT *,
        ROW_NUMBER() OVER
          (PARTITION BY CategoryID ORDER BY UnitsSold DESC,ProductID) AS SalesPosition
    FROM ProductSales
)
SELECT CategoryName,ProductID,ProductName,UnitsSold,SalesRevenue,SalesPosition
FROM RankedProducts
WHERE SalesPosition<=3
ORDER BY CategoryName,SalesPosition;
GO

/* TASK 4: Monthly sales and month-on-month change for each product.
   A product/month grid is built so months with no sales appear as zero.
*/
;WITH MonthList AS
(
    SELECT CAST('2026-09-01' AS DATE) AS SalesMonth
    UNION ALL
    SELECT DATEADD(MONTH,1,SalesMonth)
    FROM MonthList
    WHERE SalesMonth<'2026-12-01'
),
ProductMonthSales AS
(
    SELECT
        p.ProductID,
        p.ProductName,
        m.SalesMonth,
        COALESCE(SUM(ol.Quantity*ol.UnitPrice),0) AS MonthlySales
    FROM dbo.Product p
    CROSS JOIN MonthList m
    LEFT JOIN dbo.SalesOrder so
      ON so.OrderStatus='PAID'
     AND so.OrderDate>=m.SalesMonth
     AND so.OrderDate<DATEADD(MONTH,1,m.SalesMonth)
    LEFT JOIN dbo.OrderLine ol
      ON ol.OrderID=so.OrderID AND ol.ProductID=p.ProductID
    GROUP BY p.ProductID,p.ProductName,m.SalesMonth
),
SalesWithPreviousAndNext AS
(
    SELECT *,
        LAG(MonthlySales) OVER
          (PARTITION BY ProductID ORDER BY SalesMonth) AS PreviousMonthSales,
        LEAD(MonthlySales) OVER
          (PARTITION BY ProductID ORDER BY SalesMonth) AS NextMonthSales
    FROM ProductMonthSales
)
SELECT
    ProductID,
    ProductName,
    SalesMonth,
    MonthlySales,
    PreviousMonthSales,
    MonthlySales-PreviousMonthSales AS ChangeFromPreviousMonth,
    NextMonthSales,
    NextMonthSales-MonthlySales AS ChangeToNextMonth
FROM SalesWithPreviousAndNext
ORDER BY ProductID,SalesMonth
OPTION (MAXRECURSION 12);
GO

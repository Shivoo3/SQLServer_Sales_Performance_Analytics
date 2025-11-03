/* Total Sales and Profit by Month */

SELECT 
    d.[Year],
    d.MonthName,
    SUM(f.TotalSales) AS Total_Sales,
    SUM(f.Profit) AS Total_Profit
FROM factSales f
JOIN dimDate d ON f.DateKey = d.DateKey
GROUP BY d.[Year], d.MonthName
ORDER BY d.[Year], MIN(d.[Month]);

-----------------------------------------------

/* Top 10 Products by Sales */

SELECT TOP 10
    p.ProductName,
    SUM(f.TotalSales) AS Total_Sales,
    SUM(f.Profit) AS Total_Profit
FROM factSales f
JOIN dimProduct p ON f.ProductID = p.ProductID
GROUP BY p.ProductName
ORDER BY Total_Sales DESC;

-----------------------------------------------

/* Regional Sales Performance */

SELECT 
    c.Region,
    c.Country,
    SUM(f.TotalSales) AS Total_Sales,
    SUM(f.Profit) AS Total_Profit
FROM factSales f
JOIN dimCustomer c ON f.CustomerID = c.CustomerID
GROUP BY c.Region, c.Country
ORDER BY Total_Sales DESC;

-----------------------------------------------

/* Top 5 Customers by Profit */

SELECT TOP 5
    c.CustomerName,
    c.Country,
    SUM(f.Profit) AS Total_Profit
FROM factSales f
JOIN dimCustomer c ON f.CustomerID = c.CustomerID
GROUP BY c.CustomerName, c.Country
ORDER BY Total_Profit DESC;

-----------------------------------------------

/* Month-over-Month (MoM) Sales Growth */

WITH MonthlySales AS (
    SELECT 
        d.[Year],
        d.[Month],
        SUM(f.TotalSales) AS Total_Sales
    FROM factSales f
    JOIN dimDate d ON f.DateKey = d.DateKey
    GROUP BY d.[Year], d.[Month]
)
SELECT 
    [Year],
    [Month],
    Total_Sales,
    LAG(Total_Sales) OVER (ORDER BY [Year], [Month]) AS Prev_Month_Sales,
    ROUND(
        (Total_Sales - LAG(Total_Sales) OVER (ORDER BY [Year], [Month])) * 100.0 /
        NULLIF(LAG(Total_Sales) OVER (ORDER BY [Year], [Month]), 0), 2
    ) AS MoM_Growth_Percent
FROM MonthlySales
ORDER BY [Year], [Month];


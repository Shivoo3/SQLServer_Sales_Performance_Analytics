/* Summary Reporting */

CREATE OR ALTER PROC sp_GetSalesSummary
    @StartDate DATE,
    @EndDate DATE
AS
BEGIN
    SELECT 
        d.[Year],
        d.MonthName,
        SUM(f.TotalSales) AS Total_Sales,
        SUM(f.Profit) AS Total_Profit
    FROM factSales f
    JOIN dimDate d ON f.DateKey = d.DateKey
    WHERE d.FullDate BETWEEN @StartDate AND @EndDate
    GROUP BY d.[Year], d.MonthName
    ORDER BY d.[Year], MIN(d.[Month]);
END;

EXEC sp_GetSalesSummary @StartDate = '2025-01-01', @EndDate = '2025-11-01';


-----------------------------------------------

/* Top Products */

CREATE OR ALTER PROC sp_GetTopProducts
    @TopN INT,
    @SortBy NVARCHAR(20)
AS
BEGIN
    SELECT TOP (@TopN)
        p.ProductName,
        p.Category,
        SUM(f.Quantity) AS Total_Quantity,
        SUM(f.TotalSales) AS Total_Sales,
        SUM(f.Profit) AS Total_Profit
    FROM factSales f
    JOIN dimProduct p ON f.ProductID = p.ProductID
    GROUP BY p.ProductName, p.Category
    ORDER BY 
        CASE 
            WHEN @SortBy = 'Sales' THEN SUM(f.TotalSales)
            WHEN @SortBy = 'Profit' THEN SUM(f.Profit)
            WHEN @SortBy = 'Quantity' THEN SUM(f.Quantity)
        END DESC;
END;

EXEC sp_GetTopProducts @TopN = 5, @SortBy = 'Profit';
EXEC sp_GetTopProducts @TopN = 10, @SortBy = 'Sales';
EXEC sp_GetTopProducts @TopN = 5, @SortBy = 'Quantity';

-----------------------------------------------

/* Regional Performance */

CREATE OR ALTER PROC sp_GetRegionalPerformance
    @Region NVARCHAR(50) = NULL  -- Optional filter
AS
BEGIN
    SELECT 
        c.Region,
        c.Country,
        SUM(f.TotalSales) AS Total_Sales,
        SUM(f.Profit) AS Total_Profit
    FROM factSales f
    JOIN dimCustomer c ON f.CustomerID = c.CustomerID
    WHERE @Region IS NULL OR c.Region = @Region
    GROUP BY c.Region, c.Country
    ORDER BY Total_Sales DESC;
END;

EXEC sp_GetRegionalPerformance;
EXEC sp_GetRegionalPerformance @Region = 'Middle East';

-----------------------------------------------

/* Growth KPI */

CREATE OR ALTER PROC sp_GetGrowthKPI
AS
BEGIN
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
        ) AS MoM_Growth_Percent,
        LAG(Total_Sales, 12) OVER (ORDER BY [Year], [Month]) AS Prev_Year_Sales,
        ROUND(
            (Total_Sales - LAG(Total_Sales, 12) OVER (ORDER BY [Year], [Month])) * 100.0 /
            NULLIF(LAG(Total_Sales, 12) OVER (ORDER BY [Year], [Month]), 0), 2
        ) AS YoY_Growth_Percent
    FROM MonthlySales
    ORDER BY [Year], [Month];
END;

EXEC sp_GetGrowthKPI;

/* Create tables */

CREATE TABLE dimDate (
    DateKey INT PRIMARY KEY,
    FullDate DATE,
    [Year] INT,
    [Month] INT,
    MonthName VARCHAR(20),
    [Quarter] INT
);

CREATE TABLE dimCustomer (
    CustomerID INT PRIMARY KEY,
    CustomerName NVARCHAR(100),
    Country NVARCHAR(50),
    Region NVARCHAR(50)
);

CREATE TABLE dimProduct (
    ProductID INT PRIMARY KEY,
    ProductName NVARCHAR(100),
    Category NVARCHAR(50),
    SubCategory NVARCHAR(50),
    UnitPrice DECIMAL(10,2)
);

CREATE TABLE factSales (
    SalesID INT PRIMARY KEY IDENTITY(1,1),
    DateKey INT,
    CustomerID INT,
    ProductID INT,
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    Discount DECIMAL(5,2),
    TotalSales AS (Quantity * UnitPrice * (1 - Discount)) PERSISTED,
    Profit DECIMAL(10,2)
);

------------------------------------------------------------------------
/* Insert data */

INSERT INTO dimDate (DateKey, FullDate, [Year], [Month], MonthName, [Quarter])
VALUES
(20240101, '2024-01-01', 2024, 1, 'January', 1),
(20240201, '2024-02-01', 2024, 2, 'February', 1),
(20240301, '2024-03-01', 2024, 3, 'March', 1),
(20240401, '2024-04-01', 2024, 4, 'April', 2),
(20240501, '2024-05-01', 2024, 5, 'May', 2),
(20240601, '2024-06-01', 2024, 6, 'June', 2),
(20240701, '2024-07-01', 2024, 7, 'July', 3),
(20240801, '2024-08-01', 2024, 8, 'August', 3),
(20240901, '2024-09-01', 2024, 9, 'September', 3),
(20241001, '2024-10-01', 2024, 10, 'October', 4),
(20241101, '2024-11-01', 2024, 11, 'November', 4),
(20241201, '2024-12-01', 2024, 12, 'December', 4),
(20250101, '2025-01-01', 2025, 1, 'January', 1),
(20250201, '2025-02-01', 2025, 2, 'February', 1),
(20250301, '2025-03-01', 2025, 3, 'March', 1);


INSERT INTO dimCustomer (CustomerID, CustomerName, Country, Region)
VALUES
(1, 'John Smith', 'USA', 'North America'),
(2, 'Emma Brown', 'Canada', 'North America'),
(3, 'Liam Johnson', 'Germany', 'Europe'),
(4, 'Olivia Miller', 'France', 'Europe'),
(5, 'Ahmed Hassan', 'Egypt', 'Middle East'),
(6, 'Noah Wilson', 'Australia', 'Oceania'),
(7, 'Sophia Davis', 'UK', 'Europe'),
(8, 'Lucas Garcia', 'Spain', 'Europe');


INSERT INTO dimProduct (ProductID, ProductName, Category, SubCategory, UnitPrice)
VALUES
(101, 'Wireless Mouse', 'Electronics', 'Accessories', 25.00),
(102, 'Bluetooth Keyboard', 'Electronics', 'Accessories', 45.00),
(103, 'Laptop 15"', 'Electronics', 'Computers', 800.00),
(104, 'Office Chair', 'Furniture', 'Seating', 120.00),
(105, 'Standing Desk', 'Furniture', 'Tables', 350.00),
(106, 'Desk Lamp', 'Furniture', 'Lighting', 40.00),
(107, 'Printer A4', 'Electronics', 'Peripherals', 200.00),
(108, 'Paper Ream 500sheets', 'Office Supplies', 'Stationery', 6.00),
(109, 'Notebook', 'Office Supplies', 'Stationery', 3.50),
(110, 'Monitor 24"', 'Electronics', 'Displays', 150.00);

INSERT INTO factSales (DateKey, CustomerID, ProductID, Quantity, UnitPrice, Discount, Profit)
VALUES
(20240101, 1, 103, 2, 800.00, 0.05, 220.00),
(20240101, 2, 104, 3, 120.00, 0.10, 100.00),
(20240101, 3, 101, 5, 25.00, 0.00, 60.00),
(20240301, 4, 105, 1, 350.00, 0.15, 70.00),
(20240301, 5, 108, 20, 6.00, 0.00, 30.00),
(20240501, 6, 110, 2, 150.00, 0.05, 60.00),
(20240501, 7, 104, 1, 120.00, 0.00, 40.00),
(20240701, 8, 102, 2, 45.00, 0.00, 20.00),
(20240701, 1, 107, 1, 200.00, 0.10, 50.00),
(20241001, 2, 103, 1, 800.00, 0.00, 150.00),
(20241001, 5, 105, 1, 350.00, 0.00, 90.00),
(20241001, 3, 110, 3, 150.00, 0.10, 100.00),
(20250201, 4, 104, 2, 120.00, 0.05, 70.00),
(20250201, 7, 106, 4, 40.00, 0.00, 45.00),
(20250201, 8, 108, 15, 6.00, 0.00, 25.00);

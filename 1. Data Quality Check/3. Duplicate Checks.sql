--Data Quality Assessment & Duplicate Checks
--1. Identify exact duplicate records
SELECT
    Invoice,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    Customer_ID,
    Country,
    COUNT(*) AS DuplicateCount
FROM dbo.online_retail
GROUP BY
    Invoice,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    Customer_ID,
    Country
HAVING COUNT(*) > 1
ORDER BY DuplicateCount DESC;
--2. Calculate total exact duplicate records
SELECT 
    SUM(DuplicateCount) - COUNT(*) AS TotalDuplicateRecords
FROM (
    SELECT
        Invoice,
        StockCode,
        Description,
        Quantity,
        InvoiceDate,
        UnitPrice,
        Customer_ID,
        Country,
        COUNT(*) AS DuplicateCount
    FROM dbo.online_retail
    GROUP BY
        Invoice,
        StockCode,
        Description,
        Quantity,
        InvoiceDate,
        UnitPrice,
        Customer_ID,
        Country
    HAVING COUNT(*) > 1
) AS t;

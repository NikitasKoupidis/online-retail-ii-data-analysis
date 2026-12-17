--Data Import & Initial Validation
-- 1. Total number of records
SELECT
    COUNT(*) AS TotalRows
FROM dbo.online_retail;
-- 2. Check missing values in important columns
SELECT
    COUNT(*) AS TotalRows,
    COUNT(InvoiceDate) AS ValidDates,
    COUNT(UnitPrice) AS ValidPrices,
    COUNT(customer_id) AS ValidCustomerIDs,
	COUNT(Description) AS ValidDescriptions
FROM dbo.online_retail;
-- 3. Check missing values across important columns
SELECT
    COUNT(*) AS TotalRows,
    COUNT(*) - COUNT(Invoice) AS MissingInvoices,
    COUNT(*) - COUNT(StockCode) AS MissingStockCodes,
    COUNT(*) - COUNT(Description) AS MissingDescriptions,
    COUNT(*) - COUNT(Quantity) AS MissingQuantities,
    COUNT(*) - COUNT(InvoiceDate) AS MissingInvoiceDates,
    COUNT(*) - COUNT(UnitPrice) AS MissingUnitPrices,
    COUNT(*) - COUNT(Customer_ID) AS MissingCustomerIDs,
    COUNT(*) - COUNT(Country) AS MissingCountries
FROM dbo.online_retail;
-- 4. Preview imported data
SELECT TOP 10 *
FROM dbo.online_retail;
-- 5. Check date and price ranges
SELECT
    MIN(InvoiceDate) AS FirstDate,
    MAX(InvoiceDate) AS LastDate,
    MIN(UnitPrice) AS MinPrice,
    MAX(UnitPrice) AS MaxPrice
FROM dbo.online_retail;
-- 6. Inspect column data types
SELECT
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'online_retail'
ORDER BY ORDINAL_POSITION;
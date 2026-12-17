--SEPARATE RAW DATA FROM CLEANED
SELECT * 
INTO dbo.online_retail_cleaned
FROM dbo.online_retail
--Check new table
SELECT
    COUNT(*) AS TotalRows,
    COUNT(InvoiceDate) AS ValidDates,
    COUNT(UnitPrice) AS ValidPrices,
    COUNT(customer_id) AS ValidCustomerIDs
FROM dbo.online_retail_cleaned;

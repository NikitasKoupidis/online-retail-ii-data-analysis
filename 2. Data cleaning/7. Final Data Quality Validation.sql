--Final Data Quality Validation
SELECT
    COUNT(*) AS TotalRows,
    COUNT(DISTINCT Invoice) AS DistinctInvoices,
    COUNT(DISTINCT StockCode) AS DistinctStockCodes,
    SUM(CASE WHEN InvoiceDate IS NULL THEN 1 ELSE 0 END) AS NullInvoiceDates,
    SUM(CASE WHEN Description IS NULL THEN 1 ELSE 0 END) AS NullDescriptions,
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS NullCustomerIDs,
    SUM(CASE WHEN UnitPrice IS NULL THEN 1 ELSE 0 END) AS NullUnitPrices
FROM dbo.online_retail_cleaned;
--
SELECT
    SUM(CASE WHEN Quantity <= 0 THEN 1 ELSE 0 END) AS NonPositiveQuantities,
    SUM(CASE WHEN UnitPrice < 0 THEN 1 ELSE 0 END) AS NegativePrices,
    SUM(CASE WHEN UnitPrice = 0 THEN 1 ELSE 0 END) AS ZeroPrices,
    SUM(CASE WHEN Invoice LIKE 'C%' THEN 1 ELSE 0 END) AS CancelledInvoiceRows,
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS MissingCustomerIDs
FROM dbo.online_retail_cleaned;
--DUPLICATES DELETION
WITH DuplicateRecords AS
(
    SELECT *,ROW_NUMBER() OVER(PARTITION BY
				Invoice,StockCode,
				Description,Quantity,
				InvoiceDate,UnitPrice,
				Customer_ID,Country
            ORDER BY (SELECT NULL)) AS Dups
    FROM dbo.online_retail_cleaned
)
DELETE FROM DuplicateRecords
WHERE Dups > 1;	
--Table check 
SELECT COUNT(*) AS TotalRows
FROM dbo.online_retail_cleaned;
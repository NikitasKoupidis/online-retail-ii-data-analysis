--Measures
SELECT *
FROM dbo.online_retail_cleaned;
--Sales
	WITH CTE_GrossSales AS
	--Gross Sales	
		(
		SELECT 
		1 AS ID,
		SUM(Quantity*UnitPrice) AS TotalGrossSales
		FROM dbo.online_retail_cleaned
		WHERE Invoice NOT LIKE 'C%'
		)
	,CTE_CancelledSales AS
	--Cancelled Sales
		(
		SELECT 
		1 AS ID,
		SUM(Quantity*UnitPrice) AS TotalCanceledSales
		FROM dbo.online_retail_cleaned
		WHERE Invoice LIKE 'C%'
		)
	--Net Sales
	SELECT TotalGrossSales+TotalCanceledSales AS NetSales
	FROM CTE_GrossSales AS gs
	JOIN CTE_CancelledSales AS cs
	ON gs.ID=cs.ID
--Items Sold
SELECT SUM(Quantity) AS TotalNetQuantity
FROM dbo.online_retail_cleaned
WHERE UnitPrice!=0
--Total Transactions
SELECT COUNT(DISTINCT Invoice) AS TotalTransactions
FROM dbo.online_retail_cleaned
WHERE Invoice NOT LIKE 'C%'
--Average Order Value (AOV)
SELECT 
AVG(TotalOrderValue) AS AOV
FROM(
SELECT 
Invoice,
SUM(Quantity * UnitPrice) AS TotalOrderValue
FROM dbo.online_retail_cleaned
WHERE Invoice NOT LIKE 'C%' AND UnitPrice > 0
GROUP BY Invoice
)t
--Unique Customers 
SELECT COUNT(DISTINCT Customer_ID) AS UniqueCustomers,
COUNT(*)-COUNT(Customer_ID) AS NoCustomerInfoRows
FROM dbo.online_retail_cleaned
WHERE Invoice NOT LIKE 'C%'
--Total Unique Products
SELECT COUNT(DISTINCT Stockcode) AS NumberOfProducts
FROM dbo.online_retail_cleaned
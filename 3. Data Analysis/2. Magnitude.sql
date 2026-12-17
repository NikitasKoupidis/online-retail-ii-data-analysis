--Magnitude
SELECT *
FROM dbo.online_retail_cleaned
--Sales
	--Total Sales by Customer
	SELECT 
	Customer_ID,
	SUM(Quantity*UnitPrice) AS NetSales
	FROM dbo.online_retail_cleaned
	WHERE Customer_ID IS NOT NULL 
	GROUP BY Customer_ID
	ORDER BY NetSales DESC
	--Total Sales by Country
	SELECT 
	Country,
	SUM(Quantity*UnitPrice) AS NetSales
	FROM dbo.online_retail_cleaned
	WHERE Country!='Unspecified'
	GROUP BY Country
	ORDER BY NetSales DESC
	--Total Sales by product
	SELECT 
	StockCode,
	SUM(Quantity*UnitPrice) AS NetSales
	FROM dbo.online_retail_cleaned 
	GROUP BY StockCode
	ORDER BY NetSales DESC
--Customers
	--Total customers by Country
	SELECT 
	Country,
	COUNT(DISTINCT Customer_id) TotalCustomers
	FROM dbo.online_retail_cleaned
	WHERE Customer_ID IS NOT NULL
	GROUP BY Country
	ORDER BY TotalCustomers DESC
--Tranactions
	--Total Transactions by Customer
	SELECT 
	Customer_ID,
	COUNT(DISTINCT Invoice) TotalTransactions
	FROM dbo.online_retail_cleaned
	WHERE Customer_ID IS NOT NULL AND Invoice NOT LIKE 'C%'
	GROUP BY Customer_ID
	ORDER BY TotalTransactions DESC
	--Total Transactions by Product
	SELECT 
	StockCode,
	COUNT(DISTINCT Invoice) TotalTransactions
	FROM dbo.online_retail_cleaned
	WHERE Invoice NOT LIKE 'C%'
	GROUP BY StockCode
	ORDER BY TotalTransactions DESC
	--Total Transactions by Country
	SELECT 
	Country,
	COUNT(DISTINCT Invoice) TotalTransactions
	FROM dbo.online_retail_cleaned
	WHERE Invoice NOT LIKE 'C%'
	GROUP BY Country
	ORDER BY TotalTransactions DESC
--Average order value by customer
	WITH CTE_TotalValue AS(
		SELECT 
		Customer_ID,Invoice,
		SUM(Quantity*UnitPrice) AS TotalOrderValue
		FROM dbo.online_retail_cleaned
		WHERE Invoice NOT LIKE 'C%' AND UnitPrice > 0  AND Customer_ID IS NOT NULL
		GROUP BY Customer_ID,Invoice)
	SELECT
	Customer_ID,
	AVG(TotalOrderValue) AS AOV,
	COUNT(DISTINCT INVOICE) TotalTransactions
	FROM CTE_TotalValue
	GROUP BY Customer_ID
	ORDER BY AOV DESC
--Items Sold by Product
	SELECT 
	StockCode,DESCRIPTION,
	SUM(Quantity) TotalItemsSold
	FROM dbo.online_retail_cleaned
	WHERE UnitPrice!=0
	GROUP BY StockCode,Description
	ORDER BY TotalItemsSold DESC
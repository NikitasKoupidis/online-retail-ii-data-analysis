--Ranking analysis
SELECT *
FROM dbo.online_retail_cleaned
--Customers
	--Top customers by Sales
	SELECT 
	Customer_ID,
	SUM(Quantity*UnitPrice) AS GrossSales,
	ROW_NUMBER() OVER(ORDER BY SUM(Quantity*UnitPrice) DESC) CustomerRanking
	FROM dbo.online_retail_cleaned
	WHERE Customer_ID IS NOT NULL AND Invoice NOT LIKE 'C%'
	GROUP BY Customer_ID
	--Top customer by Transactions
	SELECT 
	Customer_ID,
	COUNT(DISTINCT Invoice) TotalTransactions,
	DENSE_RANK() OVER(ORDER BY COUNT(DISTINCT Invoice) DESC) AS CustomerRanking
	FROM dbo.online_retail_cleaned
	WHERE Invoice NOT LIKE 'C%' AND Customer_ID IS NOT NULL 
	GROUP BY Customer_ID
--Products
	--Top products by Net Sales
	SELECT 
	Stockcode,Description,
	SUM(Quantity*UnitPrice) AS NetSales,
	ROW_NUMBER() OVER(ORDER BY SUM(Quantity*UnitPrice) DESC) AS ProductRanking
	FROM dbo.online_retail_cleaned
	GROUP BY Stockcode,Description
	--Top products by Net Items Sold
	SELECT
	Stockcode,Description,
	SUM(Quantity) AS NetItemsSold,
	DENSE_RANK() OVER(ORDER BY SUM(Quantity)DESC) AS ProductRanking
	FROM dbo.online_retail_cleaned
	WHERE UnitPrice!=0
	GROUP BY Stockcode,Description
--Countrys
	--Top Countrys by Net Sales
	SELECT
	Country,
	SUM(Quantity*UnitPrice) AS NetSales,
	ROW_NUMBER() OVER(ORDER BY SUM(Quantity*UnitPrice)DESC) AS CountryRanking
	FROM dbo.online_retail_cleaned
	WHERE Country!='Unspecified'
	GROUP BY Country
	--Top Countrys by Net Items Sold
	SELECT 
	Country,
	SUM(Quantity) AS ItemsSold,
	DENSE_RANK() OVER(ORDER BY SUM(Quantity) DESC) AS CountryRanking
	FROM dbo.online_retail_cleaned
	WHERE UnitPrice!=0
	GROUP BY Country

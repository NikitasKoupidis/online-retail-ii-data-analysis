--PERFORMANCE ANALYSIS
SELECT *
FROM dbo.online_retail_cleaned
--Dataset Time Range
SELECT
MIN(InvoiceDate) FirstRowDate,
MAX(InvoiceDate) LastRowDate
FROM dbo.online_retail_cleaned
	--Change Over Time Analysis(Monthlty)
	SELECT
	DATETRUNC(MONTH,InvoiceDate) AS InvoiceMonth,
	SUM(Quantity*UnitPrice) AS NetSales
	FROM dbo.online_retail_cleaned
	GROUP BY DATETRUNC(MONTH,InvoiceDate)
	ORDER BY InvoiceMonth
	--Running Total Sales
	SELECT
	InvoiceMonth,
	TotalNetSales,
	SUM(TotalNetSales) OVER(PARTITION BY YEAR(InvoiceMonth) ORDER BY InvoiceMonth) AS RunningTotal
	FROM(
		SELECT
		DATETRUNC(MONTH,InvoiceDate) AS InvoiceMonth,
		SUM(Quantity*UnitPrice) AS TotalNetSales
		FROM dbo.online_retail_cleaned
		GROUP BY DATETRUNC(MONTH,InvoiceDate)
	)t
	--Rolling 3-Month Moving Average Sales
	SELECT
	InvoiceMonth,
	TotalSales,
	AVG(TotalSales) OVER(ORDER BY InvoiceMonth 
						 ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS MovingAverage
	FROM(
		SELECT 
		DATETRUNC(MONTH,InvoiceDate) AS InvoiceMonth,
		SUM(Quantity*UnitPrice) AS TotalSales
		FROM dbo.online_retail_cleaned
		GROUP BY DATETRUNC(MONTH,InvoiceDate)
	)t
	--Performance Analysis
WITH CTE_MonthlySales AS(
	SELECT
	DATETRUNC(MONTH,InvoiceDate) AS InvoiceMonth,
	SUM(Quantity*UnitPrice) AS NetSales
	FROM dbo.online_retail_cleaned
	GROUP BY DATETRUNC(MONTH,InvoiceDate)
)
, CTE_AvgMonthlySales AS(
	SELECT
	InvoiceMonth,
	NetSales,
	LAG(NetSales) OVER(ORDER BY InvoiceMonth) AS PreviousMonthSales,
	AVG(NetSales) OVER() AS OverallAvgMonthlySales
	FROM CTE_MonthlySales
)
SELECT
InvoiceMonth,
NetSales,
PreviousMonthSales,
CASE WHEN NetSales>PreviousMonthSales THEN 'Increasing'
	 WHEN NetSales=PreviousMonthSales THEN 'Stationary'
	 WHEN PreviousMonthSales IS NULL THEN NULL
	 ELSE 'Decreasing'
END AS MonthlyChange,
OverallAvgMonthlySales,
CASE WHEN NetSales>OverallAvgMonthlySales THEN 'Above Monthly Average'
	 WHEN NetSales=OverallAvgMonthlySales THEN 'Average'
	 ELSE 'Below Average'
END AS ComparisonToAvg
FROM CTE_AvgMonthlySales
ORDER BY InvoiceMonth	

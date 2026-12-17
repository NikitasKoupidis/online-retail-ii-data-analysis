--Customer Segmentation
	WITH CTE_CustomerMetrics AS(
		SELECT
		Customer_ID,
		COUNT(DISTINCT Invoice) AS NumberOfOrders,
		SUM(Quantity*UnitPrice) AS GrossSales
		FROM dbo.online_retail_cleaned
		WHERE Customer_ID IS NOT NULL AND Invoice NOT LIKE 'C%'
		GROUP BY Customer_ID
	)
	SELECT 
	Customer_Segmentation,
	SUM(GrossSales) AS Gross_Sales,
	COUNT(Customer_ID) CustomerNumber
	FROM(
		SELECT *,
		CASE WHEN GrossSales>=50000 THEN 'VIP Customers'
			 WHEN GrossSales>=10000 AND GrossSales<50000 AND NumberOfOrders>=50 THEN 'Top Customers'
			 WHEN GrossSales>=10000 AND GrossSales<50000 AND NumberOfOrders<50 THEN 'Big contributors'
			 WHEN GrossSales>0 AND GrossSales<10000 AND NumberOfOrders>1 THEN 'Regular Customers'
			 WHEN GrossSales>0 AND GrossSales<10000 AND NumberOfOrders=1 THEN 'One-Time Customers'
			 ELSE NULL
		END AS Customer_Segmentation
		FROM CTE_CustomerMetrics
	)t
	WHERE Customer_Segmentation IS NOT NULL
	GROUP BY Customer_Segmentation
--
	


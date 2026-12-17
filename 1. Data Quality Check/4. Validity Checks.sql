--Validity Checks
	--Negative Quantities
		SELECT 
		Invoice_type,
		COUNT(*) AS TotalRows,
		COUNT(DISTINCT Invoice) AS DistinctInvoices
		FROM(
			SELECT Invoice,
				CASE WHEN Invoice LIKE 'C%' THEN 'Cancelled'
					 ELSE 'Regular'
				END AS Invoice_type
			FROM dbo.online_retail
			WHERE  Quantity<0
		)t
		GROUP BY Invoice_type
	--0 Quantity
		SELECT *
		FROM dbo.online_retail
		WHERE Quantity=0
	--Negative UnitPrice
		SELECT *
		FROM dbo.online_retail
		WHERE UnitPrice<0
	--0.00 UnitPrice 
		SELECT *
		FROM dbo.online_retail
		WHERE UnitPrice=0
	--EXTREME QUANTITIES
		SELECT MAX(Quantity) MaxQuantity,
		MIN(Quantity) MinQuantity
		FROM dbo.online_retail
	--
		SELECT Invoice, StockCode, Description, Quantity, InvoiceDate, UnitPrice,Customer_ID
		FROM dbo.online_retail
		WHERE Quantity= 19152 OR Quantity=-9600
	--LARGE QUANTITIES CHECK
		SELECT COUNT(*)
		FROM dbo.online_retail
		WHERE Quantity>500
	--
		SELECT TOP 20 *
		FROM dbo.online_retail
		ORDER BY Quantity DESC
	
 	
			
		
		
		


		

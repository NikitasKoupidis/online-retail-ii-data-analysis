--HANDLING NULLS,EMPTY ENTRIES,AND NOT USEFUL DATA FOR ANALYSIS
SELECT *
FROM dbo.online_retail_cleaned
	--Exploring Nulls descriptions
		SELECT *
		FROM dbo.online_retail_cleaned
		WHERE Description IS NULL
		--Deleting all null descriptions
		DELETE
		FROM dbo.online_retail_cleaned
		WHERE Description IS NULL
		--Cheking Dataset
		SELECT COUNT(*)
		FROM dbo.online_retail_cleaned
	--Exploring lower case descriptions
			SELECT DISTINCT Description
			FROM dbo.online_retail_cleaned
			WHERE Description COLLATE Latin1_General_CS_AS = LOWER(Description)
			ORDER BY Description
				--Deleting all 'non-standart transactions' based on description
				DELETE
				FROM dbo.online_retail_cleaned
				WHERE Description COLLATE Latin1_General_CS_AS = LOWER(Description)
				--Cheking dataset
				SELECT COUNT(*)
				FROM dbo.online_retail_cleaned
	--Exploring mixed case descriptions
			SELECT DISTINCT Description
			FROM dbo.online_retail_cleaned
			WHERE Description COLLATE Latin1_General_CS_AS != UPPER(Description)
			ORDER BY Description
				--DELETING not useful data for analysis
				DELETE
				FROM dbo.online_retail_cleaned
				WHERE Description LIKE 'Adjust%' OR Description='Bank Charges' OR Description='Found' OR Description='Manual' OR Description='Rust Fixed' OR Description='This is a test product.'
				--Dataset check
				SELECT COUNT(*)
				FROM dbo.online_retail_cleaned
	--Exploring empty descriptions
			SELECT *
			FROM dbo.online_retail_cleaned
			WHERE Description=''
	--Exploring Customer_ID Nulls 
			SELECT *
			FROM dbo.online_retail_cleaned
			WHERE Customer_ID IS NULL
			--NULL Customer_IDs with 0 Price,negative quantity and not regular description
			SELECT *
			FROM dbo.online_retail_cleaned
			WHERE Customer_ID IS NULL AND UnitPrice=0 AND Description COLLATE Latin1_General_CS_AS != UPPER(Description) AND Quantity<0
				--DELETING them 
				DELETE
				FROM dbo.online_retail_cleaned
				WHERE Customer_ID IS NULL AND UnitPrice=0 AND Description COLLATE Latin1_General_CS_AS != UPPER(Description) AND Quantity<0
				--Dataset check
				SELECT COUNT(*)
				FROM dbo.online_retail_cleaned
			--NULL CustomerIDs with negative quantity,0 price
			SELECT Description,UnitPrice,Invoice,Quantity
			FROM dbo.online_retail_cleaned
			WHERE Customer_ID IS NULL AND UnitPrice=0 AND Quantity<0
			ORDER BY Description
				--Deleting them 
				DELETE
				FROM dbo.online_retail_cleaned
				WHERE Customer_ID IS NULL AND UnitPrice=0 AND Quantity<0
				--DATASET CHECK
				SELECT COUNT(*)
				FROM dbo.online_retail_cleaned
			--NULL Customers with 0 price
			SELECT *
			FROM dbo.online_retail_cleaned
			WHERE Customer_ID IS NULL AND UnitPrice=0
			--NULL Customers with negative quanity
			SELECT *
			FROM dbo.online_retail_cleaned
			WHERE Customer_ID IS NULL AND Quantity<0
	--EXPLORING Cancelled Invoices
			SELECT *
			FROM dbo.online_retail_cleaned
			WHERE Invoice LIKE 'C%' 			
	--Exploring stockcodes
			SELECT DISTINCT Description--,StockCode,UnitPrice,Quantity,Customer_ID
			FROM dbo.online_retail_cleaned
			WHERE StockCode LIKE '%[a-z]%' --AND Description COLLATE Latin1_General_CS_AS != UPPER(Description)
			ORDER BY Description
		--Exploring different types of Stockcodes
			SELECT *
			FROM dbo.online_retail_cleaned
			WHERE StockCode LIKE '%[a-z]%' AND Quantity<0
			ORDER BY StockCode
			--Sapmples
			SELECT *
			FROM dbo.online_retail_cleaned
			WHERE StockCode='S' 
				--Deleting Samples
				DELETE
				FROM dbo.online_retail_cleaned
				WHERE StockCode='S' 
			--Postage
			SELECT *
			FROM dbo.online_retail_cleaned
			WHERE StockCode='POST' AND Description='POSTAGE'
				--Deleting Postage
				DELETE
				FROM dbo.online_retail_cleaned
				WHERE StockCode='POST' AND Description='POSTAGE'
			--Discount
			SELECT *
			FROM dbo.online_retail_cleaned
			WHERE StockCode='D'
				--Deleting Discount
				DELETE
				FROM dbo.online_retail_cleaned
				WHERE StockCode='D' 
			--
			SELECT *
			FROM dbo.online_retail_cleaned
			WHERE StockCode LIKE '%[a-z]%' AND UnitPrice=0
			ORDER BY StockCode
				--DELETE DOTCOM POSTAGE
				DELETE
				FROM dbo.online_retail_cleaned
				WHERE StockCode LIKE 'DOT'
			--Gift Vouchers
			SELECT *
			FROM dbo.online_retail_cleaned
			WHERE StockCode LIKE 'Gift%'
				--Deleting Gift Vouchers
				DELETE
				FROM dbo.online_retail_cleaned
				WHERE StockCode LIKE 'Gift%'
	--Negative Quantities
		SELECT *
		FROM dbo.online_retail_cleaned
		WHERE Quantity<0 AND Invoice NOT LIKE 'C%'
	--0 Price
		SELECT *
		FROM dbo.online_retail_cleaned
		WHERE UnitPrice=0 AND Customer_ID IS NULL
--Extreme quantities
	SELECT  *
	FROM dbo.online_retail_cleaned
	WHERE Quantity>500 AND UnitPrice=0
	ORDER BY Quantity DESC
--
	SELECT  *
	FROM dbo.online_retail_cleaned
	WHERE Quantity>500 AND UnitPrice>0
	ORDER BY Quantity DESC
--
	SELECT *
	FROM dbo.online_retail_cleaned
	WHERE Quantity>0 AND Invoice LIKE 'C%'
--
	SELECT *
	FROM dbo.online_retail_cleaned
	WHERE Quantity<0 AND Invoice NOT LIKE 'C%'



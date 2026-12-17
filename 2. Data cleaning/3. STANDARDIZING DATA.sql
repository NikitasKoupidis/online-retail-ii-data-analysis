--STANDARDIZING DATA
SELECT *
FROM dbo.online_retail_cleaned
--Checking Description Collumn
	SELECT  Description,StockCode
	FROM dbo.online_retail_cleaned
	ORDER BY Description
	--
	SELECT COUNT(DISTINCT Description),
	COUNT(DISTINCT TRIM(Description))
	FROM dbo.online_retail_cleaned
--Standardazing Descriptions
WITH CTE AS
(
    SELECT
        StockCode,
        Description,
        ROW_NUMBER() OVER (
            PARTITION BY StockCode
            ORDER BY COUNT(*) DESC, Description
        ) AS rn
    FROM dbo.online_retail_cleaned
    WHERE Description IS NOT NULL
    GROUP BY StockCode, Description
)
UPDATE r
SET Description = c.Description
FROM dbo.online_retail_cleaned r
JOIN CTE c
    ON r.StockCode = c.StockCode
WHERE c.rn = 1;
--Checking dataset
SELECT
    StockCode,
    COUNT(DISTINCT Description) AS DifferentDescriptions
FROM dbo.online_retail_cleaned
WHERE Description IS NOT NULL
GROUP BY StockCode
HAVING COUNT(DISTINCT Description) > 1
ORDER BY DifferentDescriptions DESC;
--
SELECT
    COUNT(*) AS TotalRows,
    COUNT(Description) AS NonNullDescriptions,
    COUNT(*) - COUNT(Description) AS NullDescriptions,
    COUNT(DISTINCT StockCode) AS DistinctStockCodes
FROM dbo.online_retail_cleaned;
--Checking Country
	SELECT DISTINCT Country
	FROM dbo.online_retail_cleaned
	ORDER BY Country
	--
	SELECT COUNT(DISTINCT Country),
	COUNT(DISTINCT TRIM(Country))
	FROM dbo.online_retail_cleaned;
	

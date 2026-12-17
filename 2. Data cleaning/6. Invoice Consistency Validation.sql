--Invoice Consistency Validation
	--Customer ID Consistency
		SELECT
			Invoice,
			COUNT(DISTINCT customer_id) AS DifferentCustomers
		FROM dbo.online_retail_cleaned
		WHERE customer_id IS NOT NULL
		GROUP BY Invoice
		HAVING COUNT(DISTINCT customer_id) > 1
		ORDER BY DifferentCustomers DESC;
	--Country Consistency
SELECT
    Invoice,
    COUNT(DISTINCT Country) AS DifferentCountries
FROM dbo.online_retail_cleaned
WHERE Country IS NOT NULL
GROUP BY Invoice
HAVING COUNT(DISTINCT Country) > 1
ORDER BY DifferentCountries DESC;
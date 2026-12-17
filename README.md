Online Retail II – Customer Analytics & Business Strategy
Project Overview
This project analyzes the UCI Online Retail II dataset using Microsoft SQL Server to investigate data quality, evaluate sales performance, understand customer purchasing behavior, and identify business insights.
The analysis focuses on the 2009–2010 dataset, following a structured workflow that includes data quality assessment, data cleaning, exploratory data analysis, and customer segmentation.
The objective is to transform raw transactional data into reliable information that can support business decision-making.
Business Objectives
The project aims to answer the following business questions:
    • What is the overall sales performance of the business?
    • Which countries, products, and customers contribute the most to sales?
    • Which customers generate the highest revenue and which purchase most frequently?
    • How does sales performance change over time?
    • Which products generate the highest sales value and sales volume?
    • Which customers contribute more based on their purchasing behavior?
Dataset & Tools
Dataset: UCI Online Retail II
    • Period analyzed: 2009–2010 sheet only
    • Original records: 525,461
    • Original table: dbo.online_retail
Tools:
    • Microsoft SQL Server 2022 Express
    • SQL Server Management Studio (SSMS)
1. Data Quality Assessment
The initial dataset contained 525,461 records. Before performing any analysis, a series of data quality checks were conducted to identify missing values, duplicates, invalid values, and unusual transactions.
Key Findings
| Data Quality Issue | Records | Percentage |
|---|---:|---:|
| Missing Customer IDs | 107,927 | 20.54% |
| Missing Descriptions | 2,928 | 0.56% |
| Additional Exact Duplicate Rows | 6,865 | 1.31% |
| Negative Quantities | 12,326 | — |
| Zero Unit Prices | 3,687 | — |
| Negative Unit Prices | 3 | — |
| Quantities Above 500 | 609 | — |
The quantity column also contained extreme values, ranging from -9,600 to 19,152.
Assessment Conclusions
The initial assessment highlighted several issues that required further investigation:
    • Missing customer identifiers limited customer-level analysis.
    • Duplicate records could lead to overstated sales and transaction metrics.
    • Negative quantities required investigation to distinguish cancellations from other unusual transactions.
    • Zero and negative prices required separate treatment.
    • Extreme quantities needed to be evaluated before deciding whether they represented valid transactions.
2. Data Cleaning
A separate table, dbo.online_retail_cleaned, was created to perform all cleaning operations while retaining the original data.
Cleaning Operations
The cleaning process included:
    1. Duplicate Removal: Identified exact duplicates using all eight original columns and removed 6,865 additional duplicate rows, retaining one record from each identical group.
    2. Missing and Non-Standard Records: Removed records with missing descriptions when combined with zero UnitPrice and missing Customer_ID, non-standard lowercase descriptions, and selected unusual transactions that were not suitable for the intended sales analysis. 
    3. Accounting and Administrative Records: Removed administrative entries, test products, and other non-standard records.
    4. Product Description Standardization: Standardized product descriptions using the most frequent description for each StockCode. Alphabetical ordering was used to resolve ties.
    5. Non-Product Categories: Removed samples, postage, discounts, gift vouchers, and DOTCOM postage entries.
Cleaning Results
| Metric | Records |
|---|---:|
| Original Dataset | 525,461 |
| Records Removed | 12,913 |
| Final Cleaned Dataset | 512,548 |
| Data Retention Rate | 97.54% |
The final cleaned dataset contains:
    • 512,548 records
    • 24,714 distinct invoices
    • 4,099 distinct products (StockCodes)
    • 103,454 records with missing Customer IDs
    • 9,571 cancelled invoice rows
    • 414 zero-price records
Final Data Validation
The final validation confirmed that:
    • No NULL InvoiceDate values remained.
    • No NULL Description values remained.
    • No NULL UnitPrice values remained.
    • No negative UnitPrice values remained.
    • Product descriptions were consistent within each StockCode.
    • No exact duplicates from the identified duplicate groups remained.
    • All remaining non-positive quantity records corresponded to cancelled invoices.
Analytical Treatment of Remaining Records
Not every unusual record was removed. Some were intentionally retained and handled according to the analytical objective:
    • Missing Customer IDs: Retained for overall sales analysis but excluded from customer-level calculations requiring customer identification.
    • Cancelled Invoices: Retained and treated as negative values when calculating Net Sales and Net Items Sold. Excluded from non-cancelled transaction counts and customer purchasing frequency.
    • Zero-Price Transactions: Retained in the cleaned dataset but excluded from paid product quantity calculations. Zero-price lines contribute zero monetary value to sales totals. AOV is calculated at invoice level across all non-cancelled invoices. 
    • Incomplete Period: December 2010 contains data only through December 9 and is therefore not a complete month.
3. Exploratory Data Analysis
The exploratory analysis was organized into five main areas.
3.1 Overall Business Measures
The initial analysis established the main performance indicators of the business.
| Metric | Result |
|---|---:|
| Gross Sales | €9,831,520.28 |
| Cancelled Sales | -€307,140.58 |
| Net Sales | €9,524,379.70 |
| Net Items Sold | 5,597,038 |
| Non-Cancelled Transactions | 20,597 |
| Average Order Value (AOV) | €477.33 |
| Unique Customers | 4,286 |
| Unique Products | 4,099 |
Gross Sales represent sales from non-cancelled invoices, while Net Sales account for cancelled transactions as negative values.
AOV is calculated as the average value of non-cancelled invoices.
3.2 Magnitude Analysis
This analysis examined the distribution of business activity across customers, countries, and products.
The main measures included:
    • Net Sales by customer, country, and product.
    • Number of customers by country.
    • Transaction frequency by customer, country, and product.
    • Average Order Value by customer.
    • Net Items Sold by product.
3.3 Ranking Analysis
Ranking functions were used to identify the leading customers, products, and countries according to different performance indicators.
Key Findings:
Customers
    • Customer 18102 ranked first in sales value from non-cancelled invoices.
    • Customer 14911 recorded the highest purchasing frequency, with 184 transactions.
    • The highest-value customer is not necessarily the most frequent customer.
Products
    • Product 22423 generated the highest Net Sales, reaching €162,885.71.
    • Product 21212 recorded the highest Net Items Sold, with 59,346 units.
    • Sales value and sales volume rankings reveal different aspects of product performance.
Countries
    • The United Kingdom ranked first in sales activity, contributing approximately €8.22 million in Net Sales.
3.4 Performance Analysis
Time-based analysis was conducted to examine changes in sales performance throughout the available period.
The analysis included:
    • Monthly Net Sales.
    • Yearly Running Total Sales.
    • Rolling 3-Month Moving Average.
    • Month-over-Month Sales Comparison.
    • Comparison with Overall Average Monthly Sales.
Key Findings:
    • November 2010 recorded the highest monthly Net Sales, reaching €1,395,916.80.
    • The 3-month moving average peaked in November 2010 at approximately €1,102,561.
    • Six months recorded an increase in sales compared with the previous month.
    • Average monthly Net Sales across the 13 available months were approximately €732,644.59.
December 2010 should be interpreted with caution because the available data covers only the period through December 9.
3.5 Customer Segmentation
Customers were segmented according to their purchasing value and transaction frequency.
Only non-cancelled invoices were considered when calculating customer sales and order frequency.
Segmentation Criteria
| Segment | Sales Value | Number of Orders |
|---|---:|---:|
| VIP Customers | ≥ €50,000 | Any |
| Top Customers | €10,000–€49,999.99 | ≥ 50 |
| Big Contributors | €10,000–€49,999.99 | < 50 |
| Regular Customers | €0–€9,999.99 | > 1 |
| One-Time Customers | €0–€9,999.99 | 1 |
Segmentation Results
| Customer Segment | Customers | Share |
|---|---:|---:|
| VIP Customers | 15 | 0.35% |
| Top Customers | 7 | 0.16% |
| Big Contributors | 86 | 2.01% |
| Regular Customers | 2,767 | 64.56% |
| One-Time Customers | 1,411 | 32.92% |
| **Total** | **4,286** | **100%** |
Key Finding:
Approximately 97.5% of identified customers belong to the Regular and One-Time segments.
Only 108 customers fall into the VIP, Top Customer, and Big Contributor categories combined.
This highlights the importance of understanding customer retention and identifying opportunities to increase purchasing frequency and customer value.
The segmentation thresholds are project-specific analytical choices and should not be interpreted as universal business classifications.
4. Key Business Insights
The analysis produced several important findings:
    1. Strong Market Concentration: The United Kingdom accounts for approximately €8.22 million in Net Sales, indicating significant dependence on one market.
    2. Customer Value vs. Frequency: Customer 18102 leads in sales value, while Customer 14911 leads in transaction frequency. Revenue contribution and purchasing frequency are therefore different dimensions of customer behavior.
    3. Different Product Performance Patterns: Product 22423 leads in sales value, whereas Product 21212 leads in units sold. High-volume products do not necessarily generate the highest revenue.
    4. Seasonal Sales Performance: November 2010 was the strongest month in the available period, suggesting a potential seasonal sales pattern worth investigating further.
    5. Customer Concentration: A relatively small group of customers belongs to the higher-value segments, while most identified customers are Regular or One-Time buyers. This creates opportunities for customer retention and purchasing-frequency initiatives.
5. SQL Skills Demonstrated
This project demonstrates practical SQL skills used in data analytics, including:
    • Data exploration and quality assessment.
    • Data cleaning and standardization.
    • Common Table Expressions (CTEs).
    • Subqueries.
    • Aggregate functions and conditional logic.
    • GROUP BY and HAVING.
    • Window Functions:
        ◦ ROW_NUMBER()
        ◦ DENSE_RANK()
        ◦ SUM() OVER()
        ◦ AVG() OVER()
        ◦ LAG()
    • Date functions and monthly aggregation using DATETRUNC().
    • Running totals and moving averages.
    • Customer segmentation using CASE expressions.
    • Data validation and consistency checks.
6. Project Structure
The repository is organized into three main stages:
Online-Retail-II-Data-Analysis/
│
├── 1. Data Quality Check/
│   ├── 1. Data Import & Initial Validation.sql
│   ├── 3. Duplicate Checks.sql
│   └── 4. Validity Checks.sql
│
├── 2. Data cleaning/
│   ├── 1. Create seperate table.sql
│   ├── 2. Deleting Duplicates.sql
│   ├── 3. STANDARDIZING DATA.sql
│   ├── 4.Nulls,EmptySpaces,Not useful data.sql
│   ├── 5.Extreme quantities.sql
│   ├── 6. Invoice Consistency Validation.sql
│   └── 7. Final Data Quality Validation.sql
│
└── 3. Data Analysis/
    ├── 1. Overall Measures.sql
    ├── 2. Magnitude.sql
    ├── 3. Ranking Analysis.sql
    ├── 4. Performance Analysis.sql
    └── 5. Customer Segmentation.sql
7. Limitations
Several limitations should be considered when interpreting the results:
    • The analysis uses only the 2009–2010 sheet of the Online Retail II dataset.
    • December 2010 is incomplete, covering data only through December 9.
    • Approximately 20.18% of the cleaned dataset has missing Customer IDs, limiting customer-level analysis.
    • Product description standardization uses the most frequent description per StockCode. This may merge some genuine description variations.
    • Customer segmentation thresholds were defined specifically for this project.
    • The analysis is based on historical transactional data and does not incorporate external factors such as marketing campaigns, operating costs, or market conditions.
Conclusion
This project demonstrates an end-to-end SQL data analytics workflow, from initial data quality assessment and cleaning to exploratory analysis and business-oriented insights.
By preserving the original dataset, applying documented cleaning rules, validating the resulting data, and analyzing customer and sales behavior, the project transforms raw retail transactions into structured and actionable business information.
It also demonstrates how SQL can be used not only to retrieve data, but to investigate business performance, identify patterns, and support analytical decision-making.

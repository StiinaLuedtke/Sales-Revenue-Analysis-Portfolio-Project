# Sales-Revenue-Analysis-Portfolio-Project
This project analyzes retail sales data to identify revenue trends across product categories, payment methods, sales locations and discount status. The project demonstrates an end-to-end data analysis workflow including data cleaning, SQL analysis and data visualization.

## Key Findings

### 1. Revenue was relatively balanced across product categories

Revenue was distributed fairly evenly across the eight product categories, with Butchers generating the highest revenue at $208,118. Milk Products generated the lowest revenue at $180,112, a difference of approximately $28,000. No single product category dominated overall sales.

### 2. Online and in-store revenue were nearly equal

Online sales generated $791,401, representing 50.99% of total revenue, while in-store sales generated $760,670, representing 49.01%. The small difference indicates that both sales channels contributed almost equally to overall revenue.


### 3. Payment methods generated similar levels of revenue

Cash generated the highest revenue at $537,710. Digital Wallet and Credit Card sales were nearly identical at $507,279 and $507,082 respectively. The results suggest that customers used all three payment methods relatively evenly, with no single method accounting for a disproportionately large share of revenue.

### 4. Discount status contained missing values

Revenue was similar across transactions marked True, False and Null for discount status. Null values represent transactions where discount status was not recorded in the source data. These transactions were retained to preserve total revenue rather than removing valid sales records, while the missing discount status was identified as a data-quality issue.

### 5. Monthly revenue remained relatively stable over time

Monthly revenue was generally consistent from 2022 through 2024, with normal month-to-month fluctuations and no sustained upward or downward trend. January 2025 appears substantially lower because the dataset only contains transactions through January 18. Therefore, January 2025 should be treated as a partial month and not interpreted as a decline in sales performance.

## Tools Used

- Google Sheets — data cleaning, validation and exploratory analysis
- SQLite — SQL querying and analysis
- Tableau Public — data visualization and interactive dashboard development

- ## Data Cleaning

The original dataset required cleaning and validation before analysis. The cleaning process included:

- Removing duplicate records
- Trimming excess whitespace
- Standardizing inconsistent category values and correcting misspellings
- Identifying and resolving missing values where supporting transaction data allowed a reliable correction
- Standardizing discount status values
- Validating payment methods, sales locations and transaction dates
- Verifying data types before exporting the cleaned dataset for SQL analysis

- ## SQL Analysis

After cleaning the dataset, the data was imported into SQLite for analysis. SQL queries were used to examine:

- Total revenue by product category
- Revenue by payment method
- Revenue by sales location
- Monthly revenue trends
- Revenue based on discount status

- ## Tableau Dashboard

An interactive Tableau dashboard was created to present the results of the analysis. The dashboard includes:

- Sales revenue by product category
- Revenue by payment method
- Revenue by sales location
- Monthly sales revenue over time
- Revenue impact of discount status

The dashboard also documents the missing discount-status values and identifies January 2025 as a partial month containing transactions only through January 18.

## Conclusion

The analysis found that revenue was broadly balanced across product categories, sales locations and payment methods, with no single area overwhelmingly driving sales. Monthly revenue also remained relatively stable throughout the period analyzed.

The project demonstrates a complete analytics workflow from data cleaning and validation through SQL analysis and Tableau visualization, while accounting for missing data and incomplete reporting periods that could otherwise lead to misleading conclusions.

## Interactive Dashboard

View the interactive dashboard on Tableau Public:

[Sales Revenue Analysis — Tableau Dashboard](https://public.tableau.com/views/SalesRevenueAnalysis_17867188795720/Dashboard1)


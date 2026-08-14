/* Retail Store Sales Analysis
Created by Stiina Luedtke
Created on 8/11/2026*/

SELECT*
FROM cleaned_sales
LIMIT 10;

/* Check total number of records*/
SELECT count(*) as
total_records
FROM cleaned_sales;

/*Calculate total revenue*/
SELECT sum("Total Spent") as "Total Revenue"
FROM cleaned_sales;


/*Calculate average transaction value*/
SELECT avg("Total Spent") as "Average Transaction Value"
FROM cleaned_sales;

/*Calculate revenue by category*/
SELECT
	Category,
	sum("Total Spent") as "Total Revenue"
FROM cleaned_sales 
GROUP BY Category
ORDER BY "total Revenue" DESC;


/*Calculate Revenue by location*/
SELECT 
	Location,
	sum("Total Spent") as "Total Revenue"
FROM cleaned_sales
GROUP by Location
ORDER by "Total Revenue" DESC;


/* Calculate revenue by payment method*/
SELECT 
	"Payment Method",
	sum("Total Spent") as "Total Revenue"
FROM cleaned_sales
GROUP by "Payment Method"
ORDER by "Total Revenue" DESC;


/*Find top 10 items by revenue*/
SELECT
	"Clean Item",
	sum("Total Spent") as "Total Revenue"
FROM cleaned_sales
WHERE "Clean Item" is NOT NULL
GROUP by  "Clean Item"
ORDER by "Total Revenue" DESC
LIMIT 10;


/* Calculate revenue by year*/
SELECT
	strftime('%Y', "Transaction Date") as "Year",
	sum("Total Spent") as "Total Revenue"
FROM cleaned_sales
WHERE "Transaction Date" is NOT NULL
GROUP by strftime('%Y',"Transaction Date")
ORDER by "Year";


/*Calculate revenue by discount status*/
SELECT
	"Discount Applied",
	count(*) as "Transactions",
	sum("Total Spent") as "Total Revenue",
	avg("Total Spent") as "Average Transaction"
FROM cleaned_sales
GROUP by "Discount Applied";


/*Find top 10 customers by revenue*/
SELECT
	"Customer ID",
	count(*) as "Transactions",
	sum("Total Spent") as "Total Revenue",
	avg("Total Spent") as "Average Transaction"
	FROM cleaned_sales
	WHERE "Customer ID" is NOT NULL
	GROUP by "Customer ID"
	ORDER by "Total Revenue" DESC
	LIMIT 10;
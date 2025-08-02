WITH customer_last_purchase AS(	
	SELECT 
		customerkey,
		cleaned_name,
		orderdate,
		ROW_NUMBER() OVER(PARTITION BY customerkey ORDER BY orderdate DESC) AS row_num,
		first_purchase_date,
		cohort_year 
	FROM
		cohort_analysis 
), customer_churned AS(
	SELECT 
		customerkey,
		cleaned_name,
		orderdate AS last_purchase_date,
		CASE
			WHEN orderdate < (SELECT MAX(orderdate)FROM sales) - INTERVAL '6 months' THEN 'Churned'
			ELSE 'Active'
		END customer_status,
		cl.cohort_year 
	FROM
		customer_last_purchase cl
	WHERE
		row_num = 1 AND cl.first_purchase_date < (SELECT MAX(orderdate)FROM sales) - INTERVAL '6 months'
	GROUP BY
		customerkey,
		cleaned_name,
		orderdate,
		cohort_year 
)
SELECT 
	cohort_year,
	customer_status,
	COUNT(customerkey) AS numb_customers,
	SUM(COUNT(customerkey)) OVER(PARTITION BY cohort_year) AS total_customers,
	ROUND(COUNT(customerkey) / SUM(COUNT(customerkey)) OVER(PARTITION BY cohort_year), 2) AS customer_pct
FROM customer_churned 
GROUP BY
	cohort_year,
	customer_status
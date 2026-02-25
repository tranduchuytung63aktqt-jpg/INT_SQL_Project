--title: watch table
SELECT
	customerkey,
	cleaned_name,
	orderdate,
	first_purchase_date
FROM
	cohort_analysis;
--title: customer last purchase
WITH customer_last_purchase AS (
	SELECT
		customerkey,
		cleaned_name,
		orderdate,
		ROW_NUMBER () OVER (
			PARTITION BY customerkey
		ORDER BY
			orderdate DESC
		) AS rn,
	FROM
		cohort_analysis
)
SELECT
	customerkey,
	cleaned_name,
	orderdate AS last_purchase_date,
	CASE
		WHEN orderdate::date < '2024-04-20' - INTERVAL '6 months' THEN 'Churned'
		ELSE 'Active'
	END AS customer_status
FROM
		customer_last_purchase
WHERE
		rn = 1;
--title: Add first purchase date
WITH customer_last_purchase AS (
	SELECT
		customerkey,
		cleaned_name,
		orderdate,
		ROW_NUMBER () OVER (
			PARTITION BY customerkey
		ORDER BY
			orderdate DESC
		) AS rn,
		first_purchase_date
	FROM
		cohort_analysis
)
SELECT
	customerkey,
	cleaned_name,
	orderdate AS last_purchase_date,
	CASE
		WHEN orderdate::date < (SELECT max(orderdate) FROM sales) - INTERVAL '6 months' THEN 'Churned'
		ELSE 'Active'
	END AS customer_status
FROM
		customer_last_purchase
WHERE
		rn = 1
	AND first_purchase_date < (SELECT max(orderdate) FROM sales) - INTERVAL '6 months';
--title: CREATE Churned INTO cte
WITH customer_last_purchase AS (
	SELECT
		customerkey,
		cleaned_name,
		orderdate,
		ROW_NUMBER () OVER (
			PARTITION BY customerkey
		ORDER BY
			orderdate DESC
		) AS rn,
		first_purchase_date
	FROM
		cohort_analysis
),
churned_customer AS (
	SELECT
		customerkey,
		cleaned_name,
		orderdate AS last_purchase_date,
		CASE
			WHEN orderdate::date < (
				SELECT
					max(orderdate)
				FROM
					sales
			) - INTERVAL '6 months' THEN 'Churned'
			ELSE 'Active'
		END AS customer_status
	FROM
			customer_last_purchase
	WHERE
			rn = 1
		AND first_purchase_date < (
			SELECT
				max(orderdate)
			FROM
				sales
		) - INTERVAL '6 months'
)
SELECT
	customer_status,
	count(customerkey) AS num_customers,
	sum(count(customerkey)) OVER () AS total_customers,
	round(count(customerkey)/sum(count(customerkey)) OVER (), 2) AS status_percentage -- round (column, 2): làm tròn 2 chữ số thập phân
FROM churned_customer 
GROUP BY customer_status;
--title: add cohort_year
WITH customer_last_purchase AS (
	SELECT
		customerkey,
		cleaned_name,
		orderdate,
		ROW_NUMBER () OVER (
			PARTITION BY customerkey
		ORDER BY
			orderdate DESC
		) AS rn,
		first_purchase_date,
		cohort_year
	FROM
		cohort_analysis
),
churned_customer AS (
	SELECT
		customerkey,
		cleaned_name,
		orderdate AS last_purchase_date,
		CASE
			WHEN orderdate::date < (
				SELECT
					max(orderdate)
				FROM
					sales
			) - INTERVAL '6 months' THEN 'Churned'
			ELSE 'Active'
		END AS customer_status,
		cohort_year
	FROM
			customer_last_purchase
	WHERE
			rn = 1
		AND first_purchase_date < (
			SELECT
				max(orderdate)
			FROM
				sales
		) - INTERVAL '6 months'
)
SELECT
	cohort_year,
	customer_status,
	count(customerkey) AS num_customers,
	sum(count(customerkey)) OVER (PARTITION BY cohort_year) AS total_customers,
	round(count(customerkey)/ sum(count(customerkey)) OVER (), 2) AS status_percentage
	-- round (column, 2): làm tròn 2 chữ số thập phân
FROM
	churned_customer
GROUP BY
	cohort_year,
	customer_status;

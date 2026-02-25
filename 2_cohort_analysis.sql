SELECT
	cohort_year,
	COUNT(DISTINCT customerkey) AS total_customer,
	SUM(total_net_revenue) AS total_revenue,
	SUM(total_net_revenue)/COUNT(DISTINCT customerkey) AS consumer_revenue
FROM cohort_analysis
GROUP BY
	cohort_year
# Intermediate SQL - Sales Analysis

## Overview
{Insert Overview here}

## Business Questions
1.
2. **Cohort Analysis:** How do different customer group generate database?
3.

## Analysis Approach

### 1. {insert analysis approach here}
- {insert analysis approach here}
:mag: Query: [1_sql_.query](sql_1.sql)
**:bar_chart: Visualization**
![image_name](image_name.png)
**:brain: Key Findings**
- {insert key finding here}
**:bulb: Business Insights**
- {insert business insights here}

### 2. Cohort Analysis
- Tracked revenue and customer count per cohorts
- Cohorts were grouped by year of first purchase
- Analyzed customer retention at a cohort level
:mag: Query: [2_cohort_analysis.sql](/2_cohort_analysis.sql)
``` sql
SELECT
	cohort_year,
	COUNT(DISTINCT customerkey) AS total_customer,
	SUM(total_net_revenue) AS total_revenue,
	SUM(total_net_revenue)/COUNT(DISTINCT customerkey) AS consumer_revenue
FROM cohort_analysis
GROUP BY
	cohort_year
```

**:bar_chart: Visualization**
![Cohort Analysis](/image/2_cohort_analysis.png)

**:brain: Key Findings**
- Revenue per customer shows an alarming decreasing trend over time
   - 2022–2024 cohorts are consistently performing worse than earlier cohorts
   - NOTE: Although net revenue is increasing, this is likely due to a larger customer base, which is not reflective of customer value
**:bulb: Business Insights**
- Value extracted from customers is decreasing over time and needs further investigation.

- In 2023 we saw a drop in number of customers acquired, which is concerning.

- With both lowering LTV and decreasing customer acquisition, the company is facing a potential revenue decline.
{Repeat for each analysis}

## Strategic Recommendations

1. {insert strategic recommendations here}

## Technical Details
- **Database:** PostgreSQL
- **Analysis Tools:** PostgreSQL
- **Visualization:** Chatgpt

/* Healthcare Cost Utilization Audit 
Goal: Identify Top 10 States with highest average Medicare inpatient charges. */

SELECT 
    provider_state, 
    ROUND(AVG(average_covered_charges), 2) AS avg_charges
FROM 
    `bigquery-public-data.cms_medicare.inpatient_charges_2015`
GROUP BY 
    provider_state
ORDER BY 
    avg_charges DESC
LIMIT 10;

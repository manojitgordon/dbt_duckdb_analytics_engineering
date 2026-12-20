SELECT
 DATE_TRUNC('month', search_date) AS month,
 search_term as role,
 COUNT(*) AS total_jobs
FROM  {{ref('job_posting')}}
GROUP BY month,role
ORDER BY month,role ;
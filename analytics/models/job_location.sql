SELECT 
    job_location,
    COUNT(*) AS total_jobs
FROM  {{ref('job_posting')}}
GROUP BY job_location 
ORDER BY total_jobs DESC
Limit 10;

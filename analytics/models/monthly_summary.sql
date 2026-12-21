with totals as (
    select 
        month,
        sum(total_jobs) as total_postings
    from {{ref('job_per_month')}}
    group by 1
),
remote as (
    select 
        date_trunc('month', search_date) as month,
        count(*) as remote_postings
    from {{ref('job_posting')}}
    where job_work_from_home
    group by 1
)
select month,total_postings,remote_postings,
round(100* remote_postings::decimal/total_postings::decimal,1) as remote_ratio
from totals
join remote using (month)
order by month;
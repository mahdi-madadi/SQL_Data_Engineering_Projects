/*
Question: What are the most optimal skills for data engineers—balancing both demand and salary?
- Create a ranking column that combines demand count and median salary to identify the most valuable skills.
- Focus only on remote Data Engineer positions with specified annual salaries.
- Why?
    - This approach highlights skills that balance market demand and financial reward. It weights core skills appropriately instead of letting rare, outlier skills distort the results.
    - The natural log transformation ensures that both high-salary and widely in-demand skills surface as the most practical and valuable to learn for data engineering careers.
*/


WITH optimal_skills As (
    SELECT 
        sd.skills,
        ROUND(MEDIAN(jpf.salary_year_avg), 0) AS median_salary,
        COUNT(jpf.*) AS skills_demand
    FROM
        skills_dim AS sd
    INNER JOIN 
        skills_job_dim AS sjd
            ON sd.skill_id = sjd.skill_id
    INNER JOIN 
        job_postings_fact AS jpf
            ON sjd.job_id = jpf.job_id
    WHERE 
        jpf.job_title_short = 'Data Engineer'
        AND
        jpf.job_work_from_home = TRUE
    GROUP BY
        sd.skills
)
SELECT *
FROM 
    optimal_skills
ORDER BY 
    skills_demand DESC, median_salary DESC
LIMIT 25;


/*

┌────────────┬───────────────┬───────────────┐
│   skills   │ median_salary │ skills_demand │
│  varchar   │    double     │     int64     │
├────────────┼───────────────┼───────────────┤
│ sql        │      130000.0 │         29221 │
│ python     │      135000.0 │         28776 │
│ aws        │      137320.0 │         17823 │
│ azure      │      128000.0 │         14143 │
│ spark      │      140000.0 │         12799 │
│ airflow    │      150000.0 │          9996 │
│ snowflake  │      135500.0 │          8639 │
│ databricks │      132750.0 │          8183 │
│ java       │      135000.0 │          7267 │
│ gcp        │      136000.0 │          6446 │
│ kafka      │      145000.0 │          6415 │
│ scala      │      137290.0 │          6304 │
│ redshift   │      130000.0 │          5737 │
│ hadoop     │      135000.0 │          5447 │
│ pyspark    │      140000.0 │          4898 │
│ git        │      140000.0 │          4641 │
│ power bi   │      120000.0 │          4600 │
│ nosql      │      134415.0 │          4514 │
│ tableau    │      115000.0 │          4402 │
│ docker     │      135000.0 │          4316 │
│ kubernetes │      150500.0 │          4202 │
│ sql server │      120000.0 │          3931 │
│ bigquery   │      135000.0 │          3523 │
│ mongodb    │      135750.0 │          3512 │
│ postgresql │      122500.0 │          3360 │
└────────────┴───────────────┴───────────────┘

*/
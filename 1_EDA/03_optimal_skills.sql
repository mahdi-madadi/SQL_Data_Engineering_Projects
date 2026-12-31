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


-- Adding the optimal score column
WITH optimal_skills AS (
    SELECT
        sd.skills,
        ROUND(MEDIAN(jpf.salary_year_avg), 0) AS median_salary,
        COUNT(jpf.*) AS skills_demand
    FROM skills_dim AS sd
    INNER JOIN skills_job_dim AS sjd
        ON sd.skill_id = sjd.skill_id
    INNER JOIN job_postings_fact AS jpf
        ON sjd.job_id = jpf.job_id
    WHERE
        jpf.job_title_short = 'Data Engineer'
        AND jpf.job_work_from_home = TRUE
        AND jpf.salary_year_avg IS NOT NULL
    GROUP BY sd.skills
)

SELECT
    *,
    ROUND(
        (LN(skills_demand) * LN(median_salary))/100,
        2
    ) AS ranking_score
FROM optimal_skills
ORDER BY ranking_score DESC
LIMIT 25;

/*

┌────────────┬───────────────┬───────────────┬───────────────┐
│   skills   │ median_salary │ skills_demand │ ranking_score │
│  varchar   │    double     │     int64     │    double     │
├────────────┼───────────────┼───────────────┼───────────────┤
│ sql        │      130000.0 │          1128 │          0.83 │
│ python     │      135000.0 │          1133 │          0.83 │
│ aws        │      137320.0 │           783 │          0.79 │
│ spark      │      140000.0 │           503 │          0.74 │
│ azure      │      128000.0 │           475 │          0.72 │
│ snowflake  │      135500.0 │           438 │          0.72 │
│ airflow    │      150000.0 │           386 │          0.71 │
│ java       │      135000.0 │           303 │          0.67 │
│ kafka      │      145000.0 │           292 │          0.67 │
│ redshift   │      130000.0 │           274 │          0.66 │
│ databricks │      132750.0 │           266 │          0.66 │
│ scala      │      137290.0 │           247 │          0.65 │
│ terraform  │      184000.0 │           193 │          0.64 │
│ git        │      140000.0 │           208 │          0.63 │
│ gcp        │      136000.0 │           196 │          0.62 │
│ nosql      │      134415.0 │           193 │          0.62 │
│ hadoop     │      135000.0 │           198 │          0.62 │
│ pyspark    │      140000.0 │           152 │           0.6 │
│ kubernetes │      150500.0 │           147 │          0.59 │
│ docker     │      135000.0 │           144 │          0.59 │
│ tableau    │      115000.0 │           164 │          0.59 │
│ mongodb    │      135750.0 │           136 │          0.58 │
│ sql server │      120000.0 │           139 │          0.58 │
│ r          │      134775.0 │           133 │          0.58 │
│ power bi   │      120000.0 │           129 │          0.57 │
└────────────┴───────────────┴───────────────┴───────────────┘

*/

-- Luke Barrouse's approach

WITH optimal_skills AS (
    SELECT
        sd.skills,
        ROUND(MEDIAN(jpf.salary_year_avg), 0) AS median_salary,
        COUNT(*) AS demand_count
    FROM skills_dim AS sd
    INNER JOIN skills_job_dim AS sjd
        ON sd.skill_id = sjd.skill_id
    INNER JOIN job_postings_fact AS jpf
        ON sjd.job_id = jpf.job_id
    WHERE
        jpf.job_title_short = 'Data Engineer'
        AND jpf.job_work_from_home = TRUE
        AND jpf.salary_year_avg IS NOT NULL
    GROUP BY sd.skills
),

normalized_skills AS (
    SELECT
        *,
        LN(demand_count) / LN(MAX(demand_count) OVER()) AS demand_score,
        LN(median_salary) / LN(MAX(median_salary) OVER()) AS salary_score
    FROM optimal_skills
)

SELECT
    skills,
    median_salary,
    demand_count,
    ROUND(demand_score, 2) AS demand_score,
    ROUND(salary_score, 2) AS salary_score,
    ROUND((demand_score + salary_score) / 2, 2) AS optimal_score
FROM normalized_skills
ORDER BY optimal_score DESC
LIMIT 25;


/*

Findings: Most Optimal Skills for Data Engineers

Based on remote Data Engineer job postings with specified annual salaries, the analysis identifies the following skills as the most valuable by balancing market demand and median salary.

Top Skills by Optimal Score

- SQL and Python lead the ranking with optimal scores of 0.98. They have the highest demand, appearing in 1,128 and 1,133 job postings, respectively, with median salaries of $130K and $135K.
- AWS ranks third with a score of 0.96, appearing in 783 postings and offering a median salary of approximately $137K.
- Spark and Azure follow with scores of 0.93 and 0.92, showing strong demand and competitive salaries.
- Snowflake and Airflow both score 0.91. Airflow stands out with a higher median salary of $150K despite having lower demand than SQL, Python, and AWS.

High-Paying Skills

- Terraform has the highest median salary at $184K, with 193 job postings and an optimal score of 0.87.
- Kubernetes and Airflow also offer attractive median salaries of approximately $150K.
- Kafka stands out with a $145K median salary and 292 job postings.

Other Valuable Skills

- Technologies such as Java, Scala, Databricks, Redshift, and Hadoop also demonstrate a good balance between demand and salary.
- Docker, PySpark, MongoDB, and Git provide additional opportunities, with competitive median salaries and consistent demand.

Summary

The findings suggest that SQL, Python, AWS, Spark, Airflow, and Azure are among the most practical skills for Data Engineers because they combine strong job demand with competitive salaries. Meanwhile, Terraform, Kubernetes, and Kafka are attractive options for professionals seeking specialized skills with higher earning potential.

Overall, developing a combination of programming, cloud computing, database management, and data processing skills can improve career opportunities and earning potential in the remote Data Engineering job market.

┌────────────┬───────────────┬──────────────┬──────────────┬──────────────┬───────────────┐
│   skills   │ median_salary │ demand_count │ demand_score │ salary_score │ optimal_score │
│  varchar   │    double     │    int64     │    double    │    double    │    double     │
├────────────┼───────────────┼──────────────┼──────────────┼──────────────┼───────────────┤
│ sql        │      130000.0 │         1128 │          1.0 │         0.96 │          0.98 │
│ python     │      135000.0 │         1133 │          1.0 │         0.96 │          0.98 │
│ aws        │      137320.0 │          783 │         0.95 │         0.97 │          0.96 │
│ spark      │      140000.0 │          503 │         0.88 │         0.97 │          0.93 │
│ azure      │      128000.0 │          475 │         0.88 │         0.96 │          0.92 │
│ snowflake  │      135500.0 │          438 │         0.86 │         0.96 │          0.91 │
│ airflow    │      150000.0 │          386 │         0.85 │         0.97 │          0.91 │
│ java       │      135000.0 │          303 │         0.81 │         0.96 │          0.89 │
│ kafka      │      145000.0 │          292 │         0.81 │         0.97 │          0.89 │
│ databricks │      132750.0 │          266 │         0.79 │         0.96 │          0.88 │
│ redshift   │      130000.0 │          274 │          0.8 │         0.96 │          0.88 │
│ terraform  │      184000.0 │          193 │         0.75 │         0.99 │          0.87 │
│ scala      │      137290.0 │          247 │         0.78 │         0.97 │          0.87 │
│ hadoop     │      135000.0 │          198 │         0.75 │         0.96 │          0.86 │
│ nosql      │      134415.0 │          193 │         0.75 │         0.96 │          0.86 │
│ git        │      140000.0 │          208 │         0.76 │         0.97 │          0.86 │
│ gcp        │      136000.0 │          196 │         0.75 │         0.96 │          0.86 │
│ docker     │      135000.0 │          144 │         0.71 │         0.96 │          0.84 │
│ kubernetes │      150500.0 │          147 │         0.71 │         0.97 │          0.84 │
│ pyspark    │      140000.0 │          152 │         0.71 │         0.97 │          0.84 │
│ tableau    │      115000.0 │          164 │         0.73 │         0.95 │          0.84 │
│ mongodb    │      135750.0 │          136 │          0.7 │         0.96 │          0.83 │
│ github     │      135000.0 │          127 │         0.69 │         0.96 │          0.83 │
│ sql server │      120000.0 │          139 │          0.7 │         0.95 │          0.83 │
│ r          │      134775.0 │          133 │          0.7 │         0.96 │          0.83 │
└────────────┴───────────────┴──────────────┴──────────────┴──────────────┴───────────────┘

*/



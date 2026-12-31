/*
Question: What are the most optimal skills for data engineers—balancing both demand and salary?
- Create a ranking column that combines demand count and median salary to identify the most valuable skills.
- Focus only on remote Data Engineer positions with specified annual salaries.
- Why?
    - This approach highlights skills that balance market demand and financial reward. It weights core skills appropriately instead of letting rare, outlier skills distort the results.
    - The natural log transformation ensures that both high-salary and widely in-demand skills surface as the most practical and valuable to learn for data engineering careers.
*/


WITH top_demanded_skills As (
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
    HAVING skills_demand > 100
)
SELECT *
FROM 
    top_demanded_skills
ORDER BY 
    median_salary DESC
LIMIT 25;
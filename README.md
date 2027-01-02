# Data Engineering SQL Analysis

A collection of SQL projects and practical exercises focused on exploring job market data, identifying in-demand skills, and analyzing salary trends for Data Engineering roles.

## Project Overview

The goal of this project is to use SQL to analyze Data Engineering job postings and discover which technical skills are most valuable in the job market.

The analysis focuses on three main questions:

## Business Questions

### 1. What are the most in-demand skills for Data Engineers?

**[View SQL Query](1_EDA/01_top_demanded_skills.sql)**

**Key Findings:**

- SQL and Python are the most in-demand skills.
- AWS and Azure show strong demand, highlighting the importance of cloud platforms.
- Spark is an important technology for processing large datasets.
- Airflow, Snowflake, and Databricks are also widely requested.
- Java and GCP complete the top 10 skills.

### 2. What are the highest-paying skills for Data Engineers?

**[View SQL Query](1_EDA/02_top_paying_skills.sql)**

**Key Findings:**

- Rust has the highest median salary in the analyzed results, at approximately $210K.
- Golang and Terraform offer median salaries of around $184K.
- Kubernetes combines high demand with a strong median salary.
- Airflow is particularly valuable because of its high demand and approximately $150K median salary.
- Specialized technologies can offer high salaries, but some have relatively low demand.

### 3. Which skills offer the best balance between demand and salary?

**[View SQL Query](1_EDA/03_optimal_skills.sql)**

**Key Findings:**

- Python and SQL achieve the highest overall scores, combining strong demand with competitive salaries.
- AWS, Spark, and Azure also rank highly.
- Snowflake and Airflow provide a good balance between demand and earning potential.
- Terraform offers a high median salary despite having lower demand than the leading skills.
- Kubernetes and Kafka are also valuable skills in the Data Engineering job market.

## SQL Concepts and Techniques

Throughout this project, I practiced:

- Common Table Expressions (CTEs)
- INNER JOIN
- Aggregate functions: COUNT() and MEDIAN()
- GROUP BY and ORDER BY
- Filtering with WHERE and HAVING
- Window functions
- Logarithmic normalization
- Ranking and comparing skills

## Tools and Technologies

- SQL
- DuckDB
- Visual Studio Code
- Git and GitHub

## Key Learnings

This project helped me improve my SQL skills and understand how to analyze real-world job market data.

I learned how to:

- Identify the most requested technical skills.
- Compare salaries across different technologies.
- Analyze remote Data Engineering job postings.
- Combine demand and salary into a normalized scoring method.
- Turn raw data into meaningful business insights.

## Conclusion

SQL and Python are essential skills for Data Engineers, while cloud platforms, data processing tools, and workflow orchestration technologies are also highly valuable.

The analysis shows that choosing skills based on both market demand and salary potential can provide a better understanding of career opportunities in Data Engineering.

---

**Author:** Mahdi Madadi

**GitHub:** [mahdi-madadi](https://github.com/mahdi-madadi)

**Project Repository:** [SQL Data Engineering Projects](https://github.com/mahdi-madadi/SQL_Data_Engineering_Projects)

CREATE DATABASE IF NOT EXISTS hr_analytics;
USE hr_analytics;
CREATE TABLE IF NOT EXISTS employees (
 employee_number INT PRIMARY KEY, age INT, department VARCHAR(100),
 job_role VARCHAR(100), gender VARCHAR(30), marital_status VARCHAR(30),
 years_at_company INT, monthly_income DECIMAL(12,2),
 overtime VARCHAR(10), attrition VARCHAR(10)
);

-- Map the downloaded sample columns to this schema before import.
SELECT department, COUNT(*) AS headcount
FROM employees GROUP BY department ORDER BY headcount DESC;

SELECT COUNT(*) AS headcount, SUM(attrition='Yes') AS leavers,
 ROUND(100*SUM(attrition='Yes')/COUNT(*),2) AS attrition_pct
FROM employees;

SELECT department, COUNT(*) AS headcount, SUM(attrition='Yes') AS leavers,
 ROUND(100*SUM(attrition='Yes')/COUNT(*),2) AS attrition_pct
FROM employees GROUP BY department ORDER BY attrition_pct DESC;

SELECT CASE WHEN years_at_company<2 THEN '0-1 years'
 WHEN years_at_company<5 THEN '2-4 years'
 WHEN years_at_company<10 THEN '5-9 years' ELSE '10+ years' END AS tenure_band,
 COUNT(*) AS headcount, SUM(attrition='Yes') AS leavers
FROM employees GROUP BY tenure_band;

SELECT overtime, COUNT(*) AS headcount,
 ROUND(100*SUM(attrition='Yes')/COUNT(*),2) AS attrition_pct
FROM employees GROUP BY overtime;
-- MySQL 8.0+ | Run after importing employees.csv as employees
-- 1. Data profile
SELECT COUNT(*) AS employee_rows, COUNT(DISTINCT employee_id) AS unique_employee_ids,
       SUM(employee_name IS NULL OR employee_name = '') AS missing_names
FROM employees;
-- 2. Active headcount by department
SELECT department, COUNT(*) AS active_headcount FROM employees
WHERE employment_status='Active' GROUP BY department ORDER BY active_headcount DESC;
-- 3. Average salary by department and role
SELECT department, job_title, ROUND(AVG(salary),2) AS average_salary
FROM employees GROUP BY department, job_title ORDER BY department, average_salary DESC;
-- 4. Hiring trend by year
SELECT YEAR(hire_date) AS hire_year, COUNT(*) AS hires
FROM employees GROUP BY YEAR(hire_date) ORDER BY hire_year;
-- 5. Salary rank within each department
SELECT employee_name, department, job_title, salary,
       DENSE_RANK() OVER(PARTITION BY department ORDER BY salary DESC) AS salary_rank
FROM employees ORDER BY department, salary_rank;
-- 6. Active vs inactive
SELECT employment_status, COUNT(*) AS employee_count
FROM employees GROUP BY employment_status;
-- Dataset is synthetic and intentionally small; interpret as SQL practice only.

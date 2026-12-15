-- Headcount by department
SELECT department, COUNT(*) AS headcount FROM employees WHERE employment_status='Active' GROUP BY department ORDER BY headcount DESC;
-- Average salary by role
SELECT job_title, ROUND(AVG(salary),2) AS avg_salary FROM employees GROUP BY job_title ORDER BY avg_salary DESC;
-- Hiring trend
SELECT YEAR(hire_date) AS hire_year, COUNT(*) AS hires FROM employees GROUP BY hire_year ORDER BY hire_year;
-- Rank salary within each department
SELECT employee_name, department, salary, DENSE_RANK() OVER(PARTITION BY department ORDER BY salary DESC) AS salary_rank FROM employees;

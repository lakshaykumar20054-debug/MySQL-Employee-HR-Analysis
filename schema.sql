CREATE DATABASE IF NOT EXISTS hr_analysis;
USE hr_analysis;
CREATE TABLE employees (employee_id INT PRIMARY KEY, employee_name VARCHAR(100), department VARCHAR(50), job_title VARCHAR(50), hire_date DATE, salary DECIMAL(12,2), employment_status VARCHAR(20));
-- Import employees.csv into this table.

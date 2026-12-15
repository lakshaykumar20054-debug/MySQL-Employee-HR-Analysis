# Employee HR Analysis (MySQL)

## Dataset disclosure
The included `employees.csv` is a small **synthetic demonstration dataset created for SQL practice**. It is not real employee records and must not be represented as an actual company's HR data. It has 22 rows, so findings are illustrative only.

## Questions explored
- Active headcount by department
- Average salary by role and department
- Hiring trend by year
- Salary ranking within each department
- Active vs inactive employee counts

## Run
1. Create a database and import `employees.csv` as table `employees`.
2. Confirm columns: employee_id, employee_name, department, job_title, hire_date, salary, employment_status.
3. Run `analysis_queries.sql` in MySQL 8.0+.

## Limitations
Small sample; salary figures are synthetic; no company-wide conclusions should be drawn.

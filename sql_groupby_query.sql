CREATE DATABASE IF NOT EXISTS module5_practical;
USE module5_practical;

-- Drop existing tables if re-running the script
DROP TABLE IF EXISTS sales;
DROP TABLE IF EXISTS employees;

-- Create Employees Table
CREATE TABLE employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    department VARCHAR(50) NOT NULL,
    job_role VARCHAR(50),
    salary DECIMAL(10, 2) NOT NULL,
    bonus DECIMAL(10, 2),
    hire_date DATE
);

-- Create Sales Table
CREATE TABLE sales (
    sale_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id INT,
    department VARCHAR(50) NOT NULL,
    region VARCHAR(50) NOT NULL,
    product_category VARCHAR(50),
    sale_amount DECIMAL(12, 2) NOT NULL,
    sale_date DATE,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

-- ----------------------------------------------------------------------------
-- STEP 2: INSERT SAMPLE DATA
-- ----------------------------------------------------------------------------
INSERT INTO employees (full_name, department, job_role, salary, bonus, hire_date) VALUES
('Aarav Sharma', 'IT', 'Senior Developer', 95000.00, 8000.00, '2021-03-15'),
('Priya Verma', 'IT', 'Data Engineer', 82000.00, 6500.00, '2022-07-01'),
('Rohan Das', 'IT', 'Junior Developer', 55000.00, NULL, '2024-01-10'),
('Neha Kapoor', 'Sales', 'Sales Manager', 88000.00, 12000.00, '2020-11-20'),
('Vikram Singh', 'Sales', 'Account Executive', 62000.00, 9000.00, '2022-05-12'),
('Ananya Roy', 'Sales', 'Sales Representative', 48000.00, 4500.00, '2023-09-18'),
('Kabir Mehta', 'Sales', 'Sales Representative', 51000.00, NULL, '2024-02-05'),
('Meera Nair', 'HR', 'HR Manager', 75000.00, 5000.00, '2021-06-14'),
('Siddharth Joshi', 'HR', 'Recruiter', 46000.00, 2000.00, '2023-04-22'),
('Divya Menon', 'Finance', 'Financial Analyst', 78000.00, 7000.00, '2021-08-30'),
('Arjun Patel', 'Finance', 'Accountant', 58000.00, 3500.00, '2022-12-01'),
('Tanya Gupta', 'Marketing', 'Marketing Lead', 72000.00, 6000.00, '2022-02-17');

INSERT INTO sales (emp_id, department, region, product_category, sale_amount, sale_date) VALUES
(4, 'Sales', 'North', 'Enterprise Software', 150000.00, '2026-01-12'),
(5, 'Sales', 'North', 'Cloud Services', 85000.00, '2026-01-18'),
(6, 'Sales', 'South', 'Enterprise Software', 120000.00, '2026-01-25'),
(7, 'Sales', 'West', 'Consulting', 45000.00, '2026-02-04'),
(4, 'Sales', 'East', 'Enterprise Software', 175000.00, '2026-02-14'),
(5, 'Sales', 'South', 'Cloud Services', 92000.00, '2026-02-20'),
(6, 'Sales', 'North', 'Consulting', 38000.00, '2026-03-02'),
(1, 'IT', 'North', 'Custom Integration', 110000.00, '2026-01-29'),
(2, 'IT', 'West', 'Data Migration', 95000.00, '2026-02-11'),
(1, 'IT', 'South', 'Custom Integration', 130000.00, '2026-03-05'),
(12, 'Marketing', 'North', 'Brand Sponsorship', 40000.00, '2026-02-09'),
(12, 'Marketing', 'East', 'Digital Campaign', 32000.00, '2026-03-10');

-- Verify inserted records
SELECT * FROM employees;
SELECT * FROM sales;


-- Query 1: COUNT(*) vs COUNT(column) - Notice how NULL bonuses are skipped
SELECT 
    COUNT(*) AS total_employees,
    COUNT(bonus) AS employees_with_bonus
FROM employees;

-- Query 2: COUNT(DISTINCT ...) - Count unique departments
SELECT COUNT(DISTINCT department) AS total_departments
FROM employees;

-- Query 3: SUM() - Total company salary payroll and total revenue
SELECT SUM(salary) AS total_monthly_payroll FROM employees;
SELECT SUM(sale_amount) AS total_company_revenue FROM sales;

-- Query 4: AVG() - Average salary and average deal size (rounded to 2 decimals)
SELECT 
    ROUND(AVG(salary), 2) AS average_salary,
    ROUND(AVG(bonus), 2) AS average_bonus_given
FROM employees;

-- Query 5: MIN() and MAX() - Lowest & highest salary and earliest & latest hire
SELECT 
    MIN(salary) AS lowest_salary,
    MAX(salary) AS highest_salary,
    MIN(hire_date) AS earliest_hire_date,
    MAX(hire_date) AS latest_hire_date
FROM employees;

-- Query 6: Complete Executive Summary in a Single Query
SELECT 
    COUNT(*) AS total_deals,
    SUM(sale_amount) AS total_revenue,
    ROUND(AVG(sale_amount), 2) AS avg_deal_value,
    MIN(sale_amount) AS smallest_deal,
    MAX(sale_amount) AS largest_deal
FROM sales;

-- Query 7: Department-wise headcount and total salary expenditure
SELECT 
    department,
    COUNT(*) AS headcount,
    SUM(salary) AS total_salary,
    ROUND(AVG(salary), 2) AS avg_salary
FROM employees
GROUP BY department
ORDER BY total_salary DESC;

-- Query 8: Department-wise minimum and maximum salary range
SELECT 
    department,
    MIN(salary) AS min_salary,
    MAX(salary) AS max_salary,
    (MAX(salary) - MIN(salary)) AS salary_spread
FROM employees
GROUP BY department;

-- Query 9: Regional sales performance breakdown
SELECT 
    region,
    COUNT(*) AS total_deals,
    SUM(sale_amount) AS regional_revenue,
    ROUND(AVG(sale_amount), 2) AS avg_deal_size
FROM sales
GROUP BY region
ORDER BY regional_revenue DESC;

-- Query 10: Multi-column GROUP BY (Department + Region sales analysis)
SELECT 
    department,
    region,
    COUNT(*) AS deals_closed,
    SUM(sale_amount) AS total_sales
FROM sales
GROUP BY department, region
ORDER BY department ASC, total_sales DESC;

-- Query 11: Product category revenue breakdown
SELECT 
    product_category,
    COUNT(*) AS units_sold,
    SUM(sale_amount) AS category_revenue
FROM sales
GROUP BY product_category
ORDER BY category_revenue DESC;

-- Query 12: Find departments with more than 2 employees
SELECT 
    department,
    COUNT(*) AS headcount
FROM employees
GROUP BY department
HAVING COUNT(*) > 2;

-- Query 13: Find departments where average salary exceeds 70,000
SELECT 
    department,
    ROUND(AVG(salary), 2) AS avg_salary
FROM employees
GROUP BY department
HAVING AVG(salary) > 70000
ORDER BY avg_salary DESC;

-- Query 14: Find regions generating over 200,000 in total sales
SELECT 
    region,
    SUM(sale_amount) AS regional_revenue
FROM sales
GROUP BY region
HAVING SUM(sale_amount) > 200000;

-- Query 15: Find high-performing department-region pairs (2+ deals AND > 150,000 sales)
SELECT 
    department,
    region,
    COUNT(*) AS deal_count,
    SUM(sale_amount) AS total_sales
FROM sales
GROUP BY department, region
HAVING COUNT(*) >= 2 AND SUM(sale_amount) > 150000;

SELECT 
    department,
    COUNT(*) AS senior_staff_count,
    SUM(salary) AS filtered_payroll
FROM employees
WHERE salary > 50000
GROUP BY department
HAVING SUM(salary) > 140000
ORDER BY filtered_payroll DESC;

-- Query 17: Regional sales analysis excluding small deals under 50,000
-- Scenario: Only count deals >= 50,000, then show regions with total qualifying sales > 150,000
SELECT 
    region,
    COUNT(*) AS major_deals,
    SUM(sale_amount) AS major_deal_revenue,
    ROUND(AVG(sale_amount), 2) AS avg_major_deal
FROM sales
WHERE sale_amount >= 50000
GROUP BY region
HAVING SUM(sale_amount) > 150000
ORDER BY major_deal_revenue DESC;

-- Query 18: Department sales report for Enterprise Software & Cloud Services only
SELECT 
    department,
    COUNT(*) AS core_deals,
    SUM(sale_amount) AS core_revenue
FROM sales
WHERE product_category IN ('Enterprise Software', 'Cloud Services')
GROUP BY department
HAVING COUNT(*) >= 2;


-- Query 19: Top-performing employees by total sales generated (minimum 100,000)
SELECT 
    e.emp_id,
    e.full_name,
    e.department,
    COUNT(s.sale_id) AS deals_closed,
    SUM(s.sale_amount) AS total_revenue_generated
FROM employees e
JOIN sales s 
ON e.emp_id = s.emp_id
GROUP BY e.emp_id, e.full_name, e.department
HAVING SUM(s.sale_amount) >= 100000
ORDER BY total_revenue_generated DESC;

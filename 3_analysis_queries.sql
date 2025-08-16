USE hr_salary_insights;
-- 1 . Find all the employees with their manager's name 
SELECT 
    e.name AS employee,
    e.role,
    m.name AS manager,
    e.department
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.id
ORDER BY m.name;

-- 2.Top Performers Who Earn Below Department Average
SELECT 
    e.name,
    e.department,
    e.salary,
    e.performance_rating
FROM employees e
JOIN (
    SELECT department, AVG(salary) AS dept_avg
    FROM employees
    GROUP BY department
) avg_salaries ON e.department = avg_salaries.department
WHERE e.performance_rating = 5 AND e.salary < avg_salaries.dept_avg;

-- 3.Department-wise Highest Paid Employee
SELECT 
    department, 
    name, 
    salary
FROM employees e
WHERE salary = (
    SELECT MAX(salary)
    FROM employees e2
    WHERE e.department = e2.department
);

-- 4.Salary Band Buckets (Low, Medium, High)
SELECT 
    name,
    role,
    salary,
    CASE 
        WHEN salary < 50000 THEN 'Low'
        WHEN salary BETWEEN 50000 AND 80000 THEN 'Medium'
        ELSE 'High'
    END AS salary_band
FROM employees;

-- 5. Average Salary & Performance per Role
SELECT 
    role,
    ROUND(AVG(salary), 2) AS avg_salary,
    ROUND(AVG(performance_rating), 2) AS avg_rating,
    COUNT(*) AS total_employees
FROM employees
GROUP BY role
ORDER BY avg_salary DESC;

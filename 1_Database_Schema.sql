CREATE DATABASE HR_Salary_Insights;
USE HR_Salary_Insights;
CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    department VARCHAR(50),
    role VARCHAR(50),
    salary DECIMAL(10,2),
    performance_rating INT,
    manager_id INT  -- Self-reference
);

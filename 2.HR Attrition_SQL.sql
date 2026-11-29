
-- ------------------------------------------------------------
-- STEP 1: CREATE DATABASE AND TABLE
-- ------------------------------------------------------------
CREATE DATABASE IF NOT EXISTS hr_analytics;
USE hr_analytics;

DROP TABLE IF EXISTS employee_attrition;

CREATE TABLE employee_attrition (
    EmployeeID INT PRIMARY KEY,
    Age INT,
    Department VARCHAR(50),
    JobRole VARCHAR(50),
    SalaryBand VARCHAR(20),
    YearsAtCompany INT,
    YearsInRole INT,
    JobSatisfaction INT,  -- 1-4 scale
    WorkLifeBalance INT,  -- 1-4 scale
    Attrition VARCHAR(3),     -- 'Yes' or 'No'
    Gender VARCHAR(10),
    Education INT,        -- 1-5 scale
    Overtime VARCHAR(3)       -- 'Yes' or 'No'
);


-- ------------------------------------------------------------
-- QUERY A: Attrition Rate per Department
-- ------------------------------------------------------------
SELECT 
    Department,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM employee_attrition
GROUP BY Department
ORDER BY attrition_rate_pct DESC;

-- ------------------------------------------------------------
-- QUERY B: Average Tenure of Employees Who Left vs Stayed
-- ------------------------------------------------------------
SELECT 
    Attrition,
    ROUND(AVG(YearsAtCompany), 2) AS avg_years_at_company,
    ROUND(AVG(YearsInRole), 2) AS avg_years_in_role,
    COUNT(*) AS employee_count
FROM employee_attrition
GROUP BY Attrition
ORDER BY Attrition;

-- ------------------------------------------------------------
-- QUERY C: Overtime Workers Attrition Rate vs Non-Overtime
-- ------------------------------------------------------------
SELECT 
    Overtime,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM employee_attrition
GROUP BY Overtime
ORDER BY attrition_rate_pct DESC;

-- ------------------------------------------------------------
-- QUERY D: Attrition by Salary Band
-- ------------------------------------------------------------
SELECT 
    SalaryBand,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct,
    ROUND(AVG(YearsAtCompany), 1) AS avg_tenure_years,
    ROUND(AVG(JobSatisfaction), 2) AS avg_job_satisfaction
FROM employee_attrition
GROUP BY SalaryBand
ORDER BY 
    CASE SalaryBand 
        WHEN 'Low' THEN 1 
        WHEN 'Medium' THEN 2 
        WHEN 'High' THEN 3 
    END;

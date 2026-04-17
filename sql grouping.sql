CREATE DATABASE SalaryDB;
USE Daniel;

CREATE TABLE salary_reports (
    State VARCHAR(50),
    Job VARCHAR(50),
    Salary DECIMAL(10,2)
);
INSERT INTO salary_reports VALUES
('California', 'IT', 150000.00),
('California', 'Marketing', 130000.00),
('Texas', 'IT', 100000.00),
('Texas', 'Marketing', 80000.00);

--GROUPING SETS Query (Main Answer)

--This single query will give:

--Total salary for each state
--Total salary for each job
--Salary for state + job
--Grand total

SELECT 
    State,
    Job,
    SUM(Salary) AS Total_Salary
FROM salary_reports
GROUP BY GROUPING SETS (
    (State, Job),   -- state + job
    (State),        -- total per state
    (Job),          -- total per job
    ()              -- grand total
);
SELECT 
    ISNULL(State, 'ALL States') AS State,
    ISNULL(Job, 'ALL Jobs') AS Job,
    SUM(Salary) AS Total_Salary
FROM salary_reports
GROUP BY GROUPING SETS (
    (State, Job),
    (State),
    (Job),
    ()
);
--What This Query Does
--(state, job) → salary for each state + job combination
--(state) → total salary for each state
--(job) → total salary for each job
--() → grand total



SELECT 
    ISNULL(state, 'ALL States') AS state,
    ISNULL(job, 'ALL Jobs') AS job,
    SUM(salary) AS total_salary
FROM salary_reports
GROUP BY 
    GROUPING SETS (
        (state, job),
        (state),
        (job),
        ()
    )
ORDER BY 
    state, job;

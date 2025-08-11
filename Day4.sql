-- Day 4
-- 1. List all employees with their project names. If an employee is not assigned to any project, show 'No Project' instead of NULL.
select Name,
coalesce(p.ProjectName,"No Project") as Project_Name
from employees as e 
left join employeeprojects as emp
 on e.EmpId=emp.EmpId
left join projects as p
 on emp.ProjectID=p.ProjectId;

-- 2 Find the total number of projects each department is handling and show 'High Load' if the count is more than 3, else 'Normal Load'
WITH totalprojects AS (
  SELECT 
    d.DepartmentID,
    d.DeptName,
    COUNT(p.ProjectID) AS totalproject
  FROM departments d
  LEFT JOIN projects p ON d.DepartmentID = p.DepartmentID
  GROUP BY d.DepartmentID, d.DeptName
)
SELECT 
  DeptName,totalproject,
  CASE
    WHEN totalproject > 3 THEN 'High Load'
    ELSE 'Normal Load'
  END AS Department_load
FROM totalprojects;

-- 3 Retrieve names of employees who worked more than 100 hours on any single project.
select * from employeeprojects;
with hours as
(
 select EmpID,ProjectID,sum(HoursWorked) as TotalHours
 from employeeprojects 
 group by EmpID , ProjectID
 )
 select Name,TotalHours
 from hours as h
 join employees as e
 on h.EmpID=e.EmpID
 where TotalHours>100;
 
 -- 4 Find the department(s) with the highest average employee salary.
 select DeptName
 from departments as d join 
 employees as e on d.DepartmentID=e.DepartmentID
 group by d.DepartmentID
 order by avg(salary) desc
 limit 1;
 
-- or window function for ties
WITH DeptAvgRank AS (
  SELECT
    d.DepartmentID,
    d.DeptName,
    AVG(e.Salary) AS AvgSalary,
    RANK() OVER (ORDER BY AVG(e.Salary) DESC) AS salary_rank
  FROM departments d
  JOIN employees e ON d.DepartmentID = e.DepartmentID
  GROUP BY d.DepartmentID, d.DeptName
)
SELECT DeptName, AvgSalary
FROM DeptAvgRank
WHERE salary_rank = 1;

-- 5  List employees who joined before 2019 and are working on the 'Marketing Campaign' project.
WITH market_team AS (
  SELECT e.Name, e.JoiningDate
  FROM employees e
  JOIN employeeprojects emp ON e.EmpID = emp.EmpID
  JOIN projects p ON emp.ProjectID = p.ProjectID
  WHERE p.ProjectName = 'Marketing Campaign'
)
SELECT Name, JoiningDate
FROM market_team
WHERE YEAR(JoiningDate) < 2019;

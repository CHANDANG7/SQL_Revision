-- Day 3 
-- 1 List the employees who work in departments that have more than 10 employees.
select Name 
from employees
where DepartmentID in(
select DepartmentID 
from employees 
group by DepartmentID
having count(*)>10);

-- 2 Find employees whose salary is higher than the average salary in their department.
select Name
from employees as e
where salary >
( select avg(salary) 
 from employees
 where DepartmentID=e.DepartmentID );
 
-- 3 Show projects where the total hours worked is less than the average hours worked across all projects.
select distinct ProjectName
from projects as p
join employeeprojects as ep
on p.ProjectID=ep.ProjectID
group by p.ProjectID
having sum(ep.HoursWorked) < (
 select avg(Projecthours)
 from 
 (
  select sum(HoursWorked) as ProjectHours
  from employeeprojects
  group by ProjectID) as projectsum
 );
 
 -- 4 Find employees who have not worked on any project yet.
 select Name
 from employees
 where EmpID not in
 (
  select EmpID
  from employeeprojects);
  
  -- 5 List employees whose salary is in the top 10% of all employees.
 with Rankedsalaries as
 (
  select Name,salary,
  NTILE(10)over(order by salary desc) as salarydecile
  from employees
  )
  select Name
  from Rankedsalaries 
  where salarydecile=1;
  -- best version
  WITH RankedEmployees AS (
  SELECT Name, Salary,
         ROW_NUMBER() OVER (ORDER BY Salary DESC) AS rn,
         COUNT(*) OVER () AS total_count
  FROM employees
)
SELECT Name, Salary
FROM RankedEmployees
WHERE rn <= CEIL(0.1 * total_count);
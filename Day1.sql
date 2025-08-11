-- 1
select * from employees;
-- 2
select * from Departments;
select e.Name,e.Salary,d.DeptName
from Employees as e
 join departments as d on e.DepartmentID=d.DepartmentID
 where d.DeptName='IT';
 
 
-- 3
select Name, salary
from employees
where salary > 70000;

-- 4 highest paid employees
select Name,salary
from employees
order by salary desc
limit 5;
 
-- 5 who joined after jan 1,2020
select name,JoiningDate
from employees
where JoiningDate >'2020-01-01'
order by JoiningDate;
 
-- Day2
-- 1 all employees along with their department if there is null also
select e.Name,d.DeptName
from employees as e left join 
departments as d on e.DepartmentID=d.DepartmentID;

-- 2 show total salary expense and deptname
select d.DeptName,sum(salary)
from employees as e
join departments as d
on e.DepartmentID=d.DepartmentID
group by DeptName;

-- alternative
select DeptName,sum(salary)
from employees as e join
departments as d on e.DepartmentID=d.DepartmentID
group by e.DepartmentID;


-- 3 show departments having more than 8 employees along with their deptname
select DeptName,count(*)
from employees as e join
departments as d on e.DepartmentID=d.DepartmentID
group by DeptName
having count(*) >8;

-- 4 show each projects with the totalhours worked by employees
select * from employeeprojects;
select * from projects;

select ProjectName,sum(HoursWorked) as 'Total hours worked'
from employeeprojects as e
join projects as p
on e.ProjectID=p.ProjectID
group by e.ProjectID;

-- 5 show employees worked more than 200 hours along all projects
select Name,sum(HoursWorked)
from employeeprojects as ep
join employees as e
on ep.EmpID=e.EmpID
group by ep.EmpID
having sum(HoursWorked)>=200;

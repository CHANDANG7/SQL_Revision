-- Insert Departments
INSERT INTO Departments (DepartmentID, DeptName) VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance'),
(4, 'Marketing'),
(5, 'Operations') on duplicate key update DepartmentID=values(DepartmentID),DeptName=values(DeptName);

-- Insert Employees (50)
INSERT INTO Employees (EmpID, Name, DepartmentID, Salary, JoiningDate) VALUES
(1, 'Alice Johnson', 1, 75000, '2019-04-15'),
(2, 'Bob Smith', 2, 62000, '2020-06-22'),
(3, 'Charlie Davis', 3, 68000, '2018-11-10'),
(4, 'Diana Evans', 4, 59000, '2021-01-05'),
(5, 'Ethan Brown', 1, 72000, '2019-09-30'),
(6, 'Fiona Green', 5, 65000, '2017-08-19'),
(7, 'George Harris', 2, 61000, '2022-02-14'),
(8, 'Hannah White', 3, 70000, '2016-03-03'),
(9, 'Ian Clark', 4, 58000, '2019-07-21'),
(10, 'Jane Lewis', 1, 74000, '2020-12-12'),
(11, 'Kevin Young', 5, 63000, '2015-05-17'),
(12, 'Laura King', 2, 64000, '2018-09-23'),
(13, 'Mark Wright', 3, 71000, '2017-04-28'),
(14, 'Nina Scott', 4, 60000, '2021-10-11'),
(15, 'Oscar Turner', 1, 77000, '2019-02-25'),
(16, 'Paula Adams', 5, 66000, '2016-12-03'),
(17, 'Quentin Baker', 2, 61500, '2017-07-14'),
(18, 'Rachel Campbell', 3, 68000, '2019-11-19'),
(19, 'Steve Mitchell', 4, 59000, '2020-08-27'),
(20, 'Tina Roberts', 1, 73000, '2018-01-06'),
(21, 'Uma Nelson', 5, 65000, '2017-03-15'),
(22, 'Victor Perez', 2, 62000, '2020-05-04'),
(23, 'Wendy Collins', 3, 70000, '2018-10-30'),
(24, 'Xavier Stewart', 4, 58000, '2019-09-09'),
(25, 'Yvonne Sanchez', 1, 75000, '2021-07-18'),
(26, 'Zachary Ross', 5, 64000, '2016-06-26'),
(27, 'Amy Phillips', 2, 61000, '2017-11-21'),
(28, 'Brian Campbell', 3, 72000, '2018-12-15'),
(29, 'Catherine Edwards', 4, 60000, '2019-04-03'),
(30, 'David Stewart', 1, 77000, '2020-03-11'),
(31, 'Ella Morgan', 5, 65000, '2017-09-29'),
(32, 'Franklin Howard', 2, 63000, '2016-08-20'),
(33, 'Grace Cooper', 3, 68000, '2019-02-07'),
(34, 'Henry Diaz', 4, 59000, '2021-01-24'),
(35, 'Isla Turner', 1, 74000, '2018-11-16'),
(36, 'Jack Walker', 5, 66000, '2017-05-08'),
(37, 'Kara Rogers', 2, 62000, '2019-08-13'),
(38, 'Liam Foster', 3, 70000, '2020-06-30'),
(39, 'Mia Jenkins', 4, 58000, '2016-12-19'),
(40, 'Noah Bryant', 1, 75000, '2017-04-25'),
(41, 'Olivia Hayes', 5, 64000, '2018-07-02'),
(42, 'Pauline Barnes', 2, 61000, '2019-05-21'),
(43, 'Quincy Patterson', 3, 72000, '2021-03-14'),
(44, 'Rebecca Simmons', 4, 60000, '2017-10-09'),
(45, 'Samuel Morgan', 1, 77000, '2018-09-28'),
(46, 'Theresa Kelly', 5, 65000, '2020-01-17'),
(47, 'Ulysses Grant', 2, 63000, '2016-05-23'),
(48, 'Vanessa Cruz', 3, 68000, '2017-12-12'),
(49, 'Walter Diaz', 4, 59000, '2019-06-15'),
(50, 'Xena Patel', 1, 74000, '2021-02-05');

-- Insert Projects (10)
INSERT INTO Projects (ProjectID, ProjectName, DepartmentID) VALUES
(1, 'Website Revamp', 1),
(2, 'Employee Onboarding', 2),
(3, 'Budget Forecast', 3),
(4, 'Marketing Campaign', 4),
(5, 'Supply Chain Optimization', 5),
(6, 'Mobile App', 1),
(7, 'Recruitment Drive', 2),
(8, 'Tax Compliance', 3),
(9, 'Social Media Ads', 4),
(10, 'Inventory Management', 5);

-- Insert EmployeeProjects (multiple entries to show work hours)
INSERT INTO EmployeeProjects (EmpID, ProjectID, HoursWorked) VALUES
(1, 1, 120),
(1, 6, 80),
(2, 2, 100),
(3, 3, 110),
(4, 4, 90),
(5, 1, 130),
(6, 5, 100),
(7, 7, 95),
(8, 8, 105),
(9, 9, 70),
(10, 6, 85),
(11, 5, 90),
(12, 2, 60),
(13, 3, 100),
(14, 4, 75),
(15, 1, 115),
(16, 5, 80),
(17, 7, 70),
(18, 8, 110),
(19, 9, 65),
(20, 6, 90),
(21, 5, 95),
(22, 2, 100),
(23, 3, 120),
(24, 4, 80),
(25, 1, 110),
(26, 5, 85),
(27, 7, 75),
(28, 8, 115),
(29, 9, 60),
(30, 6, 95),
(31, 5, 90),
(32, 2, 65),
(33, 3, 110),
(34, 4, 85),
(35, 1, 120),
(36, 5, 80),
(37, 7, 90),
(38, 8, 100),
(39, 9, 70),
(40, 6, 110),
(41, 5, 75),
(42, 2, 85),
(43, 3, 105),
(44, 4, 95),
(45, 1, 125),
(46, 5, 80),
(47, 7, 70),
(48, 8, 115),
(49, 9, 65),
(50, 6, 90);

-- Insert SalariesHistory (some salary changes)
INSERT INTO SalariesHistory (EmpID, OldSalary, NewSalary, ChangeDate) VALUES
(1, 70000, 75000, '2020-04-01'),
(5, 68000, 72000, '2021-05-15'),
(10, 70000, 74000, '2021-12-01'),
(15, 73000, 77000, '2020-02-20'),
(20, 70000, 73000, '2019-08-01'),
(25, 70000, 75000, '2021-09-30'),
(30, 72000, 77000, '2020-04-10'),
(35, 70000, 74000, '2019-12-15'),
(40, 70000, 75000, '2018-06-20'),
(45, 73000, 77000, '2020-10-05');

-- Add an employee without any department (NULL DepartmentID)
INSERT INTO Employees (EmpID, Name, DepartmentID, Salary, JoiningDate)
VALUES (51, 'Zara NoDept', NULL, 55000, '2022-01-01');

-- Add an employee with department but no project assignment
INSERT INTO Employees (EmpID, Name, DepartmentID, Salary, JoiningDate)
VALUES (52, 'Yusuf NoProject', 1, 60000, '2022-02-15');

-- Note: No row in EmployeeProjects for EmpID = 52 (Yusuf)

-- Add a department without employees (optional)
INSERT INTO Departments (DepartmentID, DeptName) VALUES (6, 'Legal');
-- Employee without department
INSERT INTO Employees (EmpID, Name, DepartmentID, Salary, JoiningDate)
VALUES (53, 'Liam NoDept', NULL, 58000, '2023-03-10');

-- Employee with department but no project assignment
INSERT INTO Employees (EmpID, Name, DepartmentID, Salary, JoiningDate)
VALUES (54, 'Maya NoProject', 3, 62000, '2023-04-05');

-- Employee without department and no project assignment
INSERT INTO Employees (EmpID, Name, DepartmentID, Salary, JoiningDate)
VALUES (55, 'Noah NoDeptProject', NULL, 57000, '2023-05-20');

-- Employee with multiple salary changes
INSERT INTO SalariesHistory (EmpID, OldSalary, NewSalary, ChangeDate) VALUES
(51, 50000, 55000, '2022-06-01'),
(51, 55000, 60000, '2023-01-15'),
(52, 58000, 60000, '2022-12-10'),
(53, 57000, 58000, '2023-04-01');

-- Employee with no salary history (e.g. EmpID 54 and 55, no entries)

-- Employee with single salary change
INSERT INTO SalariesHistory (EmpID, OldSalary, NewSalary, ChangeDate) VALUES
(10, 70000, 74000, '2021-12-01'),
(15, 73000, 77000, '2020-02-20');

-- Some employees working on multiple projects with varying hours
INSERT INTO EmployeeProjects (EmpID, ProjectID, HoursWorked) VALUES
(51, 1, 50),
(51, 6, 40),
(52, 2, 90),
(53, 3, 100),
(54, 4, 20),
(55, 5, 10);

-- Adding more projects to department 1 (IT) to have 5 projects total
INSERT INTO Projects (ProjectID, ProjectName, DepartmentID) VALUES
(11, 'Cloud Migration', 1),
(12, 'Cybersecurity Upgrade', 1),
(13, 'AI Development', 1),
(14, 'Data Warehouse', 1);

-- Adding more projects to department 3 (Finance) to have 4 projects total
INSERT INTO Projects (ProjectID, ProjectName, DepartmentID) VALUES
(15, 'Audit Review', 3),
(16, 'Financial Modeling', 3),
(17, 'Expense Management', 3);

show tables;
delete from departments where DepartmentID is null; 
select * from departments;
select * from employeeprojects;
select * from employees;
select * from projects;
select * from salarieshistory;

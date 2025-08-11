-- Table: Employees
CREATE TABLE  if not exists Employees(
    EmpID INT PRIMARY KEY,
    Name VARCHAR(50),
    DepartmentID INT,
    Salary DECIMAL(10, 2),
    JoiningDate DATE
);

-- Table: Departments
CREATE TABLE  if not exists Departments(
    DepartmentID INT PRIMARY KEY,
    DeptName VARCHAR(50)
);

-- Table: Projects
CREATE TABLE  if not exists Projects(
    ProjectID INT PRIMARY KEY,
    ProjectName VARCHAR(50),
    DepartmentID INT
);

-- Table: EmployeeProjects
CREATE TABLE if not exists  EmployeeProjects(
    EmpID INT,
    ProjectID INT,
    HoursWorked INT,
    PRIMARY KEY (EmpID, ProjectID)
);

-- Table: SalariesHistory
CREATE TABLE if not exists SalariesHistory(
    EmpID INT,
    OldSalary DECIMAL(10, 2),
    NewSalary DECIMAL(10, 2),
    ChangeDate DATE
);
show tables;

select database();
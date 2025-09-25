DROP table if exists employee;

CREATE TABLE employee(
EmployeeID int primary key,
FirstName varchar(50),
LastName varchar(50),
DepartmentID int ,
JobID int,
Gender varchar(50),
HireDate DATE

);
select* from employee;


create table department(
DepartmentID int primary key,	
DepartmentName varchar(50),
ManagerID int
);
select *from department;

create table job(
JobID int primary key,	
JobTitle varchar(50),	
MinSalary numeric(10,2),
MaxSalary numeric(10,2)

);

select *From job;
-- Employee Counts & Aggregates

-- How many employees are there in each department?

select d.departmentname, count(e. employeeid) as total_employee
from employee e
join
department d
on e.departmentid=d.departmentid
group by d.departmentname;
	

-- How many employees are there in each JobRole?

select j.jobtitle, count(e.employeeid) AS total_employee
from employee e 
join 
job j
on e.jobid=j.jobid
group by j.jobtitle;

-- What is the employee count by gender?

select gender, count(employeeid) AS total_employee
from employee
group by gender;

-- What is the percentage of male and female employees in each department?



SELECT d.departmentname, 
SUM(CASE WHEN e.gender='Male' THEN 1 ELSE 0 END)*100.0/COUNT(*) AS Male_Percentage,
sum(case when e.gender='Female' then 1  else 0 end)*100.0/count(*) AS Female_percentage
FROm employee e
join department d
on e.departmentid=d.departmentid
group by d.departmentname;



-- Employee Details & Filtering

-- List all employees with their first and last names.
select firstname, lastname
from employee;

-- Show all employees hired after 2016-01-01.

select *from employee
where hiredate> '2016-01-01';

-- Retrieve employees whose first name starts with "Ani".

Select * from employee
where firstname like 'Ani%';

-- Find employees whose EmployeeID is greater than 250.
Select *from employee
where employeeid>250;

-- Show all female employees.
select *From employee
where gender='Female';

-- List employees with hire dates in 2016.
Select *from employee
where hiredate between '2016-01-01' AND '2016-12-31';

-- Show employees who belong to DepartmentID 5.

select *from employee
where departmentid=5;

-- List employees whose JobID is 3.

select *from 
employee
where jobid=3;

-- Show employees hired before 2016-01-01.

Select *from 
employee 
where hiredate<'2016-01-01';

-- Retrieve employees whose last name contains “ya”.

Select *from employee 
where lastname like '%y%';

-- Department Analysis

-- Show total number of employees in each department.

Select d.departmentname, count(*)
from employee e
join 
department d
on e.departmentid=d.departmentid
group by d.departmentname;

-- List departments with more than 50 employees.

Select d.departmentname, count(*) AS total_Employee
from employee e
join 
department d
on e.departmentid=d.departmentid
group by d.departmentname
having count(*)>50;

-- Show department names with their ManagerID.

select departmentname, managerid
from department ;


-- Retrieve employees along with their department names.

select e. firstname, d.departmentname
from employee e
join 
department d
on e.departmentid=d.departmentid


-- Find the department with the fewest employees.

select d.departmentname, count(*) as total_employee
from employee e
join department d
on d.departmentid=e.departmentid
group by d.departmentid
order by total_employee asc 
limit 1

-- Job Analysis

-- List all job titles along with MinSalary and MaxSalary.
select jobtitle, maxsalary, minsalary
from job;

-- Show employees with their JobTitle and salary range.
Select e.employeeid,
		e.firstname,
		e.lastname,
		j.jobtitle,
		j.minsalary,
		j.maxsalary
from employee e
join
job j
on e.jobid=j.jobid;

-- Find jobs where MaxSalary is greater than 100000.

select jobtitle, maxsalary from 
job
where maxsalary>100000;

-- List employees whose JobID has MinSalary above 40000.

SELECT 
    e.EmployeeID,
    e.FirstName,
    e.LastName,
    j.JobTitle,
    j.MinSalary,
    j.MaxSalary
FROM employee e
JOIN job j 
    ON e.JobID = j.JobID
WHERE j.MinSalary > 40000;

-- Count how many employees have each JobID.

SELECT 
    j.JobTitle,
    COUNT(e.EmployeeID) AS EmployeeCount
FROM employee e
JOIN job j 
    ON e.JobID = j.JobID
GROUP BY j.JobTitle;

-- Aggregations & Joins

-- Show the average MinSalary and MaxSalary per JobTitle.

select jobtitle, avg(minsalary) AS Min_Average, avg(maxsalary) AS max_Average
from job
group by jobtitle;

-- Count male and female employees per department.
select d.departmentname, 
	sum(case when e.gender='Male' then 1 else 0 end) AS total_male,
	sum(case when e.gender='Female' then 1 else 0 end) AS total_female
from employee e
join department d
on d.departmentid=e.departmentid
group by d.departmentname;

-- Find top 3 departments with the highest employee count.
select d.departmentname, count(*) AS Total_Employee
from employee e
join
department d
on d.departmentid=e.departmentid
group by d.departmentname
order by count(*) desc
limit 3;


-- Show the number of employees hired per year.

select EXTRACT (YEAR FROM hiredate) As hireyear, count(*) as total_employee
from employee
group by hireyear;


-- Advanced Queries


-- Find employees in the department where ManagerID = 10.
SELECT 
    e.EmployeeID,
    e.FirstName,
    e.LastName,
    d.DepartmentName,
    d.ManagerID
FROM employee e
JOIN department d 
    ON e.DepartmentID = d.DepartmentID
WHERE d.ManagerID = 255;



-- Show employees along with their JobTitle, MinSalary, and MaxSalary.
SELECT 
    e.EmployeeID,
    e.FirstName,
    e.LastName,
    j.JobTitle,
    j.MinSalary,
    j.MaxSalary
FROM employee e
JOIN job j 
    ON e.JobID = j.JobID;



-- Find departments with more than 20 male employees.
SELECT 
    d.DepartmentName,
    COUNT(*) AS MaleEmployees
FROM employee e
JOIN department d 
    ON e.DepartmentID = d.DepartmentID
WHERE e.Gender = 'Male'
GROUP BY d.DepartmentName
HAVING COUNT(*) > 20;

-- Show departments with the total number of employees and percentage of females

SELECT 
    d.DepartmentName,
    COUNT(*) AS TotalEmployees,
    ROUND(
        SUM(CASE WHEN e.Gender = 'Female' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS FemalePercentage
FROM employee e
JOIN department d 
    ON e.DepartmentID = d.DepartmentID
GROUP BY d.DepartmentName
ORDER BY DepartmentName;

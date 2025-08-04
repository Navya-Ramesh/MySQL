create database employee;
use employee;
create table employee_info(
employee_id int,first_name varchar(225),last_name varchar(225),salary int,joining_date varchar(10),dept varchar(20),primary key(employee_id));
select * from employee_info;
insert into employee_info(
employee_id,first_name,last_name,salary,joining_date,dept)values
(1,"Venkatesh","S","100000","08/28/2015","BANKING"),
(2,"Ragavi","P","75000","08/28/2015","BUSINESS"),
(3,"Gopinath","C","50000","03/02/2016","PHARMA"),
(4,"Dinesh","G","50000","03/02/2016","INSURANCE"),
(5,"Saibabu","E","40000","07/08/2017","SOFTWARE"),
(6,"Hasan","S","29000","07/08/2017","MANUFACTURING"),
(7,"Divya","P","33000","07/08/2017","HEALTHCARE"),
(8,"Aravindan","R","40000","07/08/2017","HEALTHCARE"),
(9,"Sathish","MD","45000","03/02/2016","AUTOMOBILE"),
(10,"Prasanth","PKP","34000","03/02/2016","INSURANCE"),
(11,"Vijay","R","25684","03/02/2016","BUSINESS"),
(12,"Sivakumar","K","54789","03/02/2016","SOFTWARE");

create table Incentives(EMPLOYEE_REF_ID int,INCENTIVE_DATE varchar(20),INCENTIVE_AMOUNT int,
foreign key(EMPLOYEE_REF_ID) REFERENCES employee_info(employee_id));
insert  into Incentives(EMPLOYEE_REF_ID,INCENTIVE_DATE,INCENTIVE_AMOUNT)values
(1,"01-FEB-16","5000"),
(2,"01-FEB_16","3000"),
(3,"01-FEB-17","4000"),
(1,"01-JAN-17","4500"),
(2,"01-JAN-17","3500");

select * from Incentives;

-- get all employee details in employee table
select * from employee_info;

-- get first_name,last_name from employee table
select first_name,last_name
from employee_info;

-- get first_name from employee table using alias name"employee name"
select first_name as "EmployeeName"
from employee_info;

-- get first_name from employee in upper case
select Upper(first_name) from employee_info;

-- get first_name from employee in lower case
select lower(first_name) from employee_info;

-- get unique department from employee table
select distinct DEPT from  employee_info;

-- select first 3 character of first_name from employee
select substring(first_name,1,3) from employee_info;

-- get position of 'a' in name 'ragavi' from employee table
select instr('ragavi','a') as position_of_a;

-- get first name from employee table after removing white spaces from right side
select rtrim (first_name) from employee_info;

-- get first name from employee table after removing white spaces from left side
select ltrim(first_name) from employee_info;

-- get length of first name from employee table
select length(first_name) from employee_info;

-- get first name from the employee table after replacing 'a' with '$'
  select replace (first_name,'a','$') as modified_first_name from employee_info;

-- get first name and last name as single column from employee table separated by a'_'
select CONCAT(first_name,'_', last_name) as first_name from employee_info;

-- get first name,joining year,joining month and joining date from employee table 
select first_name,
substring(joining_date,1,2),substring(joining_date,3,4),substring(joining_date,5,8)
from employee_info;

-- SQL USING ORDER BY(ASCENDING,DESCENDING)
-- get all employee details from the employee table order by first name ascending
select * from employee_info
Order by (first_name) ASC;

-- get all employee details from the employee table order by first name descending
select * from employee_info
Order by(first_name) DESC;
 
-- get all employee details from the employee table order by first name ascending and salary desending
select * from employee_info
Order by first_name ASC,salary DESC;

-- SQL where conditions
-- get employee details from employee table whose employee name is "Dinesh"
select * from employee_info
where first_name = "Dinesh";
-- get employee details from employee table whose employee name are "Dinesh" and "Roy"
select * from employee_info
where first_name = "Dinesh" or first_name = "Roy";
-- get employee details from employee table whose employee name are not "Dinesh" and "Roy"
select * from employee_info
where not first_name = "Dinesh";

-- SQL wild Card search
-- get employee details from employee table whose first name starts with's'
select first_name from employee_info where first_name like"S%";
-- get employee details from employee table whose first name contains 'v'
select first_name from employee_info where first_name like "%V%";
-- get employee details from employee table whose first name ends with 'N'
select first_name from employee_info where first_name like "%n";

-- SQL pattern making
-- get employee details from employee table whose first name ends with 'n' and name contains 4 letters
select first_name from employee_info where first_name like"__n";
-- get employee details from employee table whose first name starts with 'J' and name contains 4 letters
select first_name from employee_info where first_name like"J__";
-- get employee details from employee table who's salary greater than 60000
select * from employee_info where salary > 60000;
-- get employee details from employee table who's  salary less than 80000
select * from employee_info where salary < 80000;
-- get employee details from employee table who's salary between 50000 and 80000
select * from employee_info where salary >=50000 and salary <=80000;
-- get employee details from employee table whose name is vankatesh and ragavi
select * from employee_info where first_name = "Venkatesh" or first_name = "Ragavi";

-- SQL Escape characters
-- get names of employees from employee table who has '%' in last name
select First_Name, Last_Name from Employee_info where Last_Name like '%!%%' escape '!';
-- get last name from employee table replacing special character with white space
select replace(replace(replace(last_name, '!', ' '), '@', ' '), '#', ' ') AS Cleaned_LastName
from employee_info;
-- SQL group of functions
-- get dept,total salary with respect to a dept from employee table
Select Dept, SUM(Salary) AS Total_Salary from employee_info group by dept;
-- get dept,total salary with respect to a dept from employee table order by total salary descending
select dept,SUM(salary) AS total_salary from employee_info group by dept order by total_salary DESC;

-- SQL mathematical operations using group by
-- get dept,no of employees in a dept,total salary with respect to a dept from employee table order by salary descending
 select dept,COUNT(employee_id) AS num_employees, SUM(salary) AS total_salary from employee_info group by dept order by total_salary DESC;
 -- get dept wise average salary from employee table order by salary ascending
 select dept,avg(salary) AS averagesalary from employee_info group by dept order by averagesalary ASC;
 -- get dept wise minimum salary from employee table order by salary ascending
 select dept,MIN(salary) AS MinSalary from employee_info group by dept order by MinSalary ASC;
 -- get dept wise maximun salary from employee table order by salary ascending
 select dept, MAX(Salary) AS MaxSalary from employee_info group by dept order by maxsalary ASC;
 -- get select no of employees joined with respect to year and month from employee table
 SELECT year(joining_date) AS Join_Year, month(joining_date) AS Join_Month, COUNT(*) AS Total_Employees
 from employee_info
 group by YEAR(joining_date), MONTH(joining_date)
 order by Join_Year, Join_Month;
 -- get select dept,total salary with respect to a dept from employee table where total salary greater than 800000
 select dept, SUM(salary) AS Total_Salary
 from employee_info
 group by dept
 having SUM(SALARY) > 80000;
 
 -- get SQL joins
 -- get select first name,incentive amount from employee and incentive table for those employees who have incentives
 select e.first_name,i.incentive_amount from employee_info inner join Incentives i on e.employee_id = i.employee_id;
 -- get select first name, incentive amount from employee and incentives table for those employee who have incentives and incentive greater than 3000
 select e.first_name ,i.incentive_amount from employee_info inner join incentives i on e.employee_id = i.employee_id where i.incentive_amount>3000;
 -- get select first name,incentive amount from employee and incentives table for all employeee even if they didn't get incentives
select e.first_name,i.incentive_amount from employee_info left join incentives i on e.employee_id=i.employee_id;
-- get Select first_name, incentive amount from employee and incentives table for all employees even if they didn't get incentives and set incentive amount as 0 for those employees who didn't get incentives.
select e.first_name,coalesce(i.incentive_amount,0) as incentive_amount from employee_info left join i on e.employee_id=i.employee_id;
--  get Select first_name, incentive amount from employee and incentives table for all employees who got incentives using left join.
select e.first_name,i.incentive_amount from employee_info left join incentives i on e.employee_id where i.incentive_amount is not null;
-- get Select max incentive with respect to employee from employee and incentives table using sub query.
select e.first_name,(select max(incentive_amount) from incentives i where i.employee_id=e.employee_id) as max_incentive from employee_info;
drop database employee;
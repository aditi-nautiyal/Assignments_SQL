use amazon_db;
show tables;
# DROP TABLE `company table_tb`;
# drop table employee_table_tb;
# SET SQL_SAFE_UPDATES = 0;

# select * from employee_table_tb;
# select * from department_table_tb;
# select * from company_table_tb;

#1 Query all rows from Department table?
select * from department_table_tb;

#2 Change the name of department with id = 1 to 'Management'?
update department_table_tb set name= 'Management' where id = 1;

#3 Delete employees with salary greater than 100000?
delete from employee_table_tb where salary > 100000;

#4 Query the names of companies?
select name from company_table_tb;

#5 Query the name and city of every employee?
select name, city from employee_table_tb;

#6 Query all companies with revenue greater than 5000000?
select name from company_table_tb where revenue > 5000000;

#7 Query all companies with revenue smaller than 5000000?
select name from company_table_tb where revenue < 5000000;

#8 Query all companies with revenue smaller than 5000000, but you cannot use the '<' operator?
select name from company_table_tb where revenue between 0 and  4999999;
select name from company_table_tb where not (revenue > 5000000);

#9 Query all employees with salary greater than 50000 and smaller than 70000?
select name from employee_table_tb where salary > 50000 and salary < 70000;
select name from employee_table_tb where salary between 50001 and 69999;

#10 Query all employees with salary greater than 50 000 and smaller than 70 000, but you cannot use BETWEEN?
select name from employee_table_tb where salary > 50000 and salary < 70000;

#11 Query all employees with salary equal to 80000?
select name from employee_table_tb where salary = 80000;

#12 Query all employees with salary not equal to 80000?
select name from employee_table_tb where salary <> 80000;

#13 Query all departments (each name only once)?
select distinct name from department_table_tb; 

#14 Query names of all employees together with id of department they work in, but you cannot use JOIN?
SELECT e.name, d.id
from employee_table_tb e, department_table_tb d
WHERE e.department_id = d.id;

#15 Query names of all employees together with id of department they work in, using JOIN?
select e.name, d.id as department_id from employee_table_tb e
inner join department_table_tb d 
on e.department_id = d.id;

#16 Query name of every company together with every department?
select c.name as Comapny_name ,d.name as department_name
from company_table_tb c cross join department_table_tb d;

#17 Query employee name together with the department name that they are not working?
select e.name as emp_name, d.name as dpt_name
from employee_table_tb e,department_table_tb d
where e.department_id <> d.id;

#18 Query names of every company and change the name of column to 'Company'?
select name as Company
from company_table_tb;

#19 Query the city wise salary?
select city, sum(salary) TotalSalary
from employee_table_tb
group by city;

#20 Query the highest revenue company name?
select name from company_table_tb 
order by revenue desc limit 1;

# select name
# from company_table_tb
# where revenue = (select max(revenue) from company_table_tb);
--Lesson 3
--limiting rows using the where clause
select * from employees where department_id = 90;
select * from employees where job_id='SH_CLERK'; -- Strings are given in single quotes
-- all string searches are case sensitive

-- limit both columns and rows
select first_name,last_name, department_id from employees where department_id = 90;

-- query beautification
select
    first_name,
    last_name,
    department_id
from
    employees
where
    department_id = 110;
    
--writing a static condition (always false)
select * from employees where 6=2;
--always true
select * from employees where 1=1;

--Comparision operators
-- equals to (=)
select first_name from employees where salary = 3200;
--not equals (!= or <>)
select first_name, salary from employees where salary != 3200;
select first_name, salary from employees where salary <> 3200;
--greater than
select first_name, salary from employees where salary > 3200;
--greater than equals
select first_name, salary from employees where salary >= 3200;
--less than
select first_name, salary from employees where salary < 3200;
--less than equals
select first_name, salary from employees where salary <= 3200;

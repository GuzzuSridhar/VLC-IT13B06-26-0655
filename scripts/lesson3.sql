--Lesson 3
--limiting rows using the where clause
select * from employees where department_id = 90;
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

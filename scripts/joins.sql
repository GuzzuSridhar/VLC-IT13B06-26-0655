--Joins
--select data from multiple tables (more than 1 table)

-- display all the employee names with their department name.

select 
    first_name, last_name, department_name 
from 
    employees , departments
where
    employees.department_id = departments.department_id;
    
-- display all the names of employees 

select 
    first_name, last_name, job_title
from
    employees e, jobs j
where 
    e.job_id = j.job_id;

-- using more than 2 tables in a join

select 
    first_name, last_name, department_name , job_title
from 
    employees e, departments d, jobs j
where
    e.department_id = d.department_id
    and
    e. job_id = j.job_id;c



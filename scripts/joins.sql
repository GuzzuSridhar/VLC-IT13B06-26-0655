--Joins

-- Traditional Join syntax

--select data from multiple tables (more than 1 table)

-- display all the employee names with their department name.



select 
    first_name, last_name, department_name 
from 
    employees , departments
where
    employees.department_id = departments.department_id;
    
-- display all the names of employees with job title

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
    e. job_id = j.job_id;
    
-- Ansi join syntax

-- Natural Join (picks the column with same name and same type)
-- display all the names of employees with job title
select first_name, job_title from employees natural join jobs; -- it picks the column with same name

select first_name, department_name, job_title from employees natural join jobs natural join departments;

--equi join ( used when there are more than one matching column names)
select 
    first_name, job_title 
from employees 
join jobs
using(job_id); -- still needs the same column name in both tables.


-- do not use the alias in qualifying column
select 
    e.first_name, j.job_title 
from employees e 
join jobs j
using(j.job_id); -- qualifying column can not be aliased


-- use the on clause to join tables with no matching names)

select 
    first_name, job_title 
from employees e 
join jobs j
on e.job_id = j.job_id; -- column name in both tables can be different


-- table alias 
-- used for cleaing the column name ambiguity
select 
    first_name,  e.department_id 
from
    employees e, departments d
where
    e.department_id = d.department_id;
    
-- And operator
select 
    last_name,e.manager_id, d.department_id
from
    employees e join departments d
on (e.department_id = d.department_id)
and e.manager_id = 114;


-- optimization
-----------------------------------------------
explain plan for
select 
    first_name, job_title 
from employees e 
join jobs j
on e.job_id = j.job_id;

SELECT *
FROM TABLE(DBMS_XPLAN.DISPLAY);
-------------------------------------------------
-- self join

-- display employee names and their manager names using self join

select
        worker.first_name Employee, manager.first_name as Manager
from 
    employees worker join employees manager
on worker.manager_id = manager.employee_id;

select
        worker.first_name || ' Reports to ' || manager.first_name as Manager
from 
    employees worker join employees manager
on worker.manager_id = manager.employee_id;

-- Outer join
-- Left outer join
select 
    e.last_name, e.department_id, d.department_name
from 
    employees e left outer join departments d
on e.department_id = d. department_id;

-- right outer join
select 
    e.last_name, e.department_id, d.department_name
from 
    employees e right outer join departments d
on e.department_id = d. department_id;

-- full outer join
select 
    e.last_name, e.department_id, d.department_name
from 
    employees e full outer join departments d
on e.department_id = d. department_id;


-- making a meaning full report on employees and departments
select 
    nvl(e.last_name,'Not Assigned'), nvl(e.department_id,000), nvl(d.department_name, 'Not Assigned')
from 
    employees e full outer join departments d
on e.department_id = d. department_id;

-- cross join ( without a join condition) also called as cartesian product
select d.department_name, j.job_title from departments d cross join jobs j;




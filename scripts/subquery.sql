-- subqueries (query within a query)

-- show all the employees earning more than the organization's avg salary

select avg(salary) from employees;
select * from employees where salary > 6461;

-- combine the two queries (single row subquery)
select * from employees where salary > (select avg(salary) from employees); -- inner query gets executed first

-- show all the employes working in the IT support department
select * from employees where department_id = 
    (select department_id from departments where lower(department_name) = 'finance');
    
-- show all employees working in location 1700 (multi row subquery
select * from employees where department_id in (select department_id from departments where location_id = 1700);

-- select distinct department_id from departments where location_id = 1700;
-- select * from employees where department_id in (10,30,90,.....);

-- list all the employees working in the department that Matthew works in
select * from employees where department_id = (select department_id from employees where lower(first_name) = 'matthew');

--nested subquery
select * from employees 
where
    department_id in 
    (select department_id from departments where location_id in 
    (select location_id from locations where country_id in 
    (select country_id from countries where region_id = 
    (select region_id from regions where lower(region_name) = 'americas' )
    )));

-- decipher the steps (inner most squbquery first)
select region_id from regions where lower(region_name) = 'asia' ; -- 30
select country_id from countries where region_id = 30; -- JP, CN,IN,SG,KW,IL,ML
select location_id from locations where country_id in ('JP','CN','IN','SG','KW','IL','ML');-- 1200,1300,2000,2100,2300
select department_id from departments where location_id in (1200,1300,2000,2100,2300);

-- show all the departments which employ staff
select DEPARTMENT_ID, department_name 
    from departments 
        where DEPARTMENT_ID  in 
            (select distinct department_id 
                from employees 
                    where DEPARTMENT_ID is not null);
-- show all the departments which do not employ staff
select DEPARTMENT_ID, department_name 
    from departments 
        where DEPARTMENT_ID  not in 
            (select distinct department_id 
                from employees 
                    where DEPARTMENT_ID is not null);

-- inner subquery should never return a null when in a IN operator from outer query (if so outer query shows no records)

-- subquery that does not return a value
select * from employees where salary > (select salary from employees where lower(first_name) = 'abc');

-- Any Clause
-- Applies an OR operator to the search

select 
    first_name, salary
from 
    employees
where 
    salary > any 
        (select salary from employees where department_id = 50)
        order by salary; -- all salaries greater than 2100
select 
    first_name, salary
from 
    employees
where 
    salary < any 
        (select salary from employees where department_id = 50)
        order by salary; -- all salaries less than 8200
    
select salary from employees where department_id = 60 order by 1 desc;

-- ALL clause
-- uses the AND operator to search

select 
    first_name, salary
from 
    employees
where 
    salary > all 
        (select salary from employees where department_id = 60)
        order by salary; -- all salaries greater than 9000
        
select 
    first_name, salary
from 
    employees
where 
    salary < all 
        (select salary from employees where department_id = 60)
        order by salary; -- all salaries less than 4200
        
-- muti column subquery
select first_name, last_name, department_id from employees where (department_id,job_id) in 
(select department_id,job_id from employees where employee_id in(100,101));
select department_id,job_id from employees where employee_id in(100,101);

-- subquery in the from clause
select last_name from (select last_name,first_name from employees) order by 1 desc;



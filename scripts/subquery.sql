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


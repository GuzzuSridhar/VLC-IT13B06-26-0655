--lesson 6
--group functions (aggregate)
-- count, sum, avg, min, max

-- work on multiple records and return one value

--count(*) returns the # rows in a table.
select count(*) from departments;
select count(*) from employees;
select count(commission_pct) from employees; -- ignores null values

select sum(salary) as "SUM", round(avg(salary)) as "AVG", max(salary) as "MAX", min(salary) as "MIN" from employees;

-- max and min on all data types
select max(first_name) from employees;
select max(hire_date) from employees;

-- using distict with count
select count(distinct department_id) from employees; -- ignores the repeat count

--grouping the data by using the group by clause
select 
    department_id, 
    sum(salary) as "SUM", 
    round(avg(salary)) as "AVG", 
    max(salary) as "MAX", 
    min(salary) as "MIN" ,
    count(salary) as "Count"
from 
    employees
group by department_id;

-- in the above query the department_id is called a group by column and rest are group functions

-- group by multiple columns
select 
    department_id, job_id,
    sum(salary) as "SUM"
from 
    employees 
group by department_id, job_id
order by department_id, job_id;

-- having clause (to limit the group data)
select
    department_id,
    sum(salary) 
from 
    employees
group by 
    department_id
having 
    max(salary) > 10000;
    
-- current syntax learnt

/*
select
    column 1 [alias],
    column 2 [alias], ....
from 
    table_name
where 
    condition
group by
    column_name / position
having
    condition
order byc
    column_name / position
*/

--
--nesting group functions
select round(max(avg(salary))) from employees group by department_id;

    
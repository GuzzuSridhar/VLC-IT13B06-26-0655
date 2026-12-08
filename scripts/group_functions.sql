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
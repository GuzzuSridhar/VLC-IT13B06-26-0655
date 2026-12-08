-- Lesson 4
-- Single row functions

-- character functions
-- case conversion function (upper, lower, initcap)
select upper(first_name) from employees;
select lower(first_name) from employees;
select initcap(first_name) from employees;

-- usage
select * from employees where last_name = 'king'; -- case sensitive search
select * from employees where lower(last_name) = 'king'; -- case insensitive search
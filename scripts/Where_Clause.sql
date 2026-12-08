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

--between (and) operator
select * from employees where salary between 1000 and 9999; -- 1000 and 9999 (values)are inclusive

-- in operator
select * from employees where department_id in(60,30,50); -- using a OR condition like where dept_id= 60 or dept_id=30..

-- Like operator (2 wildcard pattern matching characters % and _)
-- % - represents zero or more characters
-- _ - represents a single character

--examples of using the _
select last_name from employees where last_name like '___';
select last_name from employees where last_name like 'L__';
select last_name from employees where last_name like '__e';

--examples of using the %
select * from employees where first_name like 'A%';
select * from employees where first_name like 'Al%';
select * from employees where first_name like '%a%';

-- find names that have the second character as 'a'
select * from employees where first_name like '_a%';

-- is operator (used with null)
select * from employees where commission_pct = null; -- will not work as null is not equal to null
select * from employees where commission_pct is null; 

--logical operators
-- and operator
select * from employees where department_id = 100 and salary > 8000;
select * from employees where department_id = 100 and department_id = 60; -- syntantically correct but not logically 

--or operator
select * from employees where department_id = 100 or salary > 8000;
select * from employees where department_id = 100 or department_id = 60 or department_id = 90;  -- can be replaced with the in operator
select * from employees where department_id in (100,60, 90);

--not  operator
select * from employees where not department_id = 90; -- use department_id != 90 instead
-- not is meant to be used with combination of IN, BETWEEN and IS operators
select * from employees where department_id NOT in (100,60, 90);
select * from employees where commission_pct is NOT null; 
select * from employees where salary NOT between 1000 and 10000; -- 1000 and 100000 not inclusive





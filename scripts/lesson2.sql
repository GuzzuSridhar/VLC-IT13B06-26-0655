--Lesson 2:


--single line comment
/*
    multiline comment
    multiline comment    
    used for commenting multiple lines
*/


--Show all records (all columns and rows) from a table
--select * from <table_name>  (* denotes all columns)
SELECT * from departments;
SELECT 
    * 
FROM 
    employees;
    
    
--display selected columns from a table
select first_name from employees;
-- seperate multiple columns with a coma
select first_name, last_name from employees;

-- dual is a builtin table
desc dual;
--one record present
select * from dual;

--
select sysdate from dual;
-- selecting sysdate from employees will result in 107 rows
--select sysdate from employees;

--
--dual table for arithmetic
select 100 * 10000 from dual;
select 100 + 10000 from dual;

-- from version 23 of Oracle, the from clause is optional for dual table
select 100 + 100;

--operator precedence
select 10 + 20 / 5 * 2 - 3;
/*
from left to right
division first
multiplication
addition
subtraction
*/

-- Arithmetic operation on a column in employees
select first_name, salary from employees;
select first_name, salary, salary*12 from employees;

select 12*salary+100 from employees;
select 12*(salary+100) from employees;

select 12*(salary+100), 12*salary+100  from employees;



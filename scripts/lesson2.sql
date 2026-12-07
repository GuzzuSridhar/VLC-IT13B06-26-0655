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

-- column alias
select first_name, salary, salary*12 from employees;
select first_name, salary as Monthly_Salary, salary*12 as ANNUAL_SALARY from employees; -- adding alias to column name
select first_name, salary  Monthly_Salary, salary*12  ANNUAL_SALARY from employees; -- as is optional
-- if there is a space needed in an alias use ""
select first_name, salary  "Monthly Salary", salary*12  "Annual Salary" from employees; 

--Concatenate  columns
select first_name||last_name "Full Name" from employees;
select first_name||' '||last_name "Full Name" from employees;  -- infuse space in between

-- using string literals
select first_name || ' '|| last_name || 's '|| ' salary is ' || salary from employees;
select first_name || ' '|| last_name || '''s '|| ' salary is ' || salary from employees;

-- using the q for handling single quotes
select q'[O'Reilly]' from dual;
select q'{O'Reilly}' from dual;
select q'(O'Reilly)' from dual;
select q'<O'Reilly>' from dual;

select first_name || ' '|| last_name || q'['s salary is ]'||salary from employees;

-- list all departments in the employee table
select department_id from employees;
-- display unique department id's
select distinct department_id from employees;
-- a query can have only one distinct keyword
select distinct department_id, job_id from employees; -- does not repeat the combination of department id and job id


-- null value means no value
-- any arithmetic operation on a null is always a null

select first_name,salary*commission_pct as comm from employees;

--
--describe the table
desc departments; -- display's the structure of the table.





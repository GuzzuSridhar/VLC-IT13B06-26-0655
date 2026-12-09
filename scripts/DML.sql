-- DML statements

-- create a temporary table to practice DML statements
create table emp as select * from employees where 1=2; -- copies only the structure

Desc emp;


INSERT 
INTO 
"SQLSTUDENT10"."EMP" 
(EMPLOYEE_ID, FIRST_NAME, LAST_NAME, EMAIL, PHONE_NUMBER, 
HIRE_DATE, JOB_ID, SALARY, COMMISSION_PCT, MANAGER_ID, DEPARTMENT_ID) 
VALUES 
(100, 'Sridhar', 'Guzzu', 'sg@test.com', 123456789, TO_DATE('2023-12-13 12:44:24', 'YYYY-MM-DD HH24:MI:SS'), 
'mgr', 5000, null, null, null);

-- syntax
insert into <table_name> [(column_list)] values (val1, val2,....);

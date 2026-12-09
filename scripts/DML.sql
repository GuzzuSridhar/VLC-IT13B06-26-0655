-- DML statements

-- create a temporary table to practice DML statements
create table emp as select * from employees where 1=2; -- copies only the structure
create table dept as select * from departments where 1=2;

Desc emp;


INSERT 
INTO 
"SQLSTUDENT10"."EMP" 
(EMPLOYEE_ID, FIRST_NAME, LAST_NAME, EMAIL, PHONE_NUMBER, 
HIRE_DATE, JOB_ID, SALARY, COMMISSION_PCT, MANAGER_ID, DEPARTMENT_ID) 
VALUES 
(100, 'Sridhar', 'Guzzu', 'sg@test.com', 123456789, TO_DATE('2023-12-13 12:44:24', 'YYYY-MM-DD HH24:MI:SS'), 
'mgr', 5000, null, null, null);

INSERT 
INTO 
"SQLSTUDENT10"."EMP" 
VALUES 
(110, 'James', 'Guzzu', 'sg@test.com', 123456789, TO_DATE('2023-12-13 12:44:24', 'YYYY-MM-DD HH24:MI:SS'), 
'mgr', 5000, null, null, null);

-- syntax
insert into <table_name> [(column_list)] values (val1, val2,....);

-- insert only into mandatory columns
insert into 
emp 
(last_name, email,hire_date, job_id) 
values 
('someone','someone@test.com',TO_DATE('2023-12-13 12:44:24', 'YYYY-MM-DD HH24:MI:SS'),'test');

insert into 
emp 
(last_name, email,hire_date, job_id) 
values 
('someone','someone@test.com',sysdate,'test');

insert into 
emp 
(last_name, email,hire_date, job_id) 
values 
('someone','someone@test.com',to_date('09-12-2026','DD-MM-YYYY'),'test');

-- insert with column list
    -- you can change the order of columns and select the required columns
-- insert without a column list
    -- follow the default column sequence
    
desc dept;

-- insert multiple records in one insert
insert into 
dept(department_id, department_name) 
values
(10,'Sales'),
(20,'mktg'),
(30,'Admin');

-- insert with a select statement
insert into 
dept(department_id, department_name) select department_id, department_name from departments;

-- finalize the insertion (all DML need this)
-- commit; -- to save permanently
-- rollback; -- to revert the insertion

rollback;

commit;

-- update statement

--syntax
/*
update <table_name> set column_name=<value>[, column_name=<value>,...] [where clause];
*/

update dept set location_id = 100; --updates all records in the table as there is no where clause

update dept set location_id = 100 where department_id >100;extract names and numbers --updates all records in the table satisfied by the where clause

-- update all the below avg salaries to the avg

update emp set salary = (select avg(salary) from employees);

-- delete statement
-- syntax
/*
delete [from] table_name [where clause];
*/

delete emp; -- deletes all records

delete from emp where employee_id = 100; -- delete specific records

truncate table emp; -- DDL statement auto commit (Clears all records)
truncate table dept; -- 



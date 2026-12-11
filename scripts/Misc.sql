--Conditional Insert all

-- Create 2 seperate tables to hold employee information based on their salary status

-- copy table structure and data
create table high_sal_emp as select * from employees; -- same as the create without where clause
create table high_sal_emp as select * from employees where 1=1; -- same as the create without where clause

-- copy table structure only
create table high_sal_emp as select employee_id, salary from employees where 1=2; -- create the structure only
create table avg_sal_emp as select employee_id, salary from employees where 1=2; -- create the structure only

-- insert ALL statement (used to insert data into more than one table)

Insert ALL 
    when salary >= 10000 then into high_sal_emp(employee_id,salary) values (employee_id,salary)
    when salary <= 10000 then into avg_sal_emp(employee_id,salary) values (employee_id,salary)
select employee_id, salary from employees;

--drop the tables

drop table high_sal_emp;
drop table avg_sal_emp;


------------------------------------------------------------------------------------------

-- flashback query

-- reveal the historic information of a column[s] in a table

/*
Select <Column_list> 
from <table_name>
AS OF TIMESTAMP (SYSTIMESTAMP - INTERVAL <Interval>);
*/


-- 10 minutes earlier
select first_name, salary from employees 
AS OF timestamp (systimestamp - interval '10' minute);

-- 1 day earlier
select first_name, salary from employees 
AS OF timestamp (systimestamp - interval '1' day);

-- As of a historic custom date
select first_name, salary from employees 
AS OF timestamp to_timestamp('2026-12-07 06:30:33','YYYY-MM-DD HH24:MI:SS');

-- report using set operators

update employees set salary=10000 where lower(first_name) = 'john';

commit;

select first_name, salary from employees 
minus
select first_name, salary from employees 
AS OF timestamp (systimestamp - interval '1' minute);






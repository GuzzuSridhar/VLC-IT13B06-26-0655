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





--Lesson 3 
--OrderBy clause

-- order by is used for sorting the records

select * from employees order by first_name; -- by default the sort is ascending
select * from employees order by first_name asc; -- mention that sort is ascending
select * from employees order by salary; -- by default the sort is ascending
select * from employees order by salary asc; -- mention that sort is ascending


-- descending sort
select * from employees order by first_name desc ; 
select * from employees order by salary desc; 

--sort on multiple columns
select * from employees order by department_id , job_id, salary desc;
-- list the jobs in all department's alphabetically and based on their salaries

select * from employees order by job_id, salary desc, department_id ;

-- sort based on alias
select first_name, salary*12 as Annual_Salary from employees order by Annual_Salary;
select first_name, salary*12 as Annual_Salary from employees order by Annual_Salary desc;

-- using the where clause with the order by
select * from employees where department_id = 50 order by department_id , job_id, salary desc;

-- order by column position
select first_name, salary from employees order by 2; -- ordered by first column
select first_name, salary from employees order by 1; -- ordered by second column


/*
select
 column1 [as alias_name],
 column2 [as alias_name], ....
from 
    table_name
where
    condition[s]
order by
    column1 [asc | desc],
    column2 [asc | desc], .....
*/




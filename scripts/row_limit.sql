--Lesson 3

-- SQL row limiting clause

--limiting # rows
select * from departments fetch first 5 rows only;
select * from departments fetch first 2 rows only;
select * from employees order by salary fetch first 1 row only;
select * from employees order by salary desc fetch first 3 row only;

--limiting % of rows
select * from employees fetch first 10 percent rows only;
select * from departments fetch first 5 percent rows only;

--offset clause to skip rows
select * from employees offset 5 rows fetch next 5 rows only;

-- with ties clause
select first_name, salary from employees order by 2 desc;
select first_name, salary from employees order by 2 desc fetch first 2 rows only;
select first_name, salary from employees order by 2 desc fetch first 2 rows with ties;



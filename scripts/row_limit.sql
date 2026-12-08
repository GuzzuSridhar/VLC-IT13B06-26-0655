--Lesson 3

-- SQL row limiting clause

select * from departments fetch first 5 rows only;
select * from departments fetch first 2 rows only;

select * from employees order by salary fetch first 1 row only;
select * from employees order by salary desc fetch first 1 row only;
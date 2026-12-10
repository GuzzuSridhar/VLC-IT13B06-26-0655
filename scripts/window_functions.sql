-- Window Function

-- work with group functions

select sum(salary), first_name from employees;

-- window functions

select first_name,salary, sum(salary) over() as "sum sal" from employees;

select employee_id, first_name, salary, RANK() OVER(order by salary desc) as sal_rank from employees;

select employee_id, first_name, salary, DENSE_RANK() OVER(order by salary desc) as sal_rank from employees;


-- partition by

select first_name,department_id, salary, sum(salary) over(partition by department_id) as "sum sal" from employees;
select first_name,department_id, salary, round(avg(salary) over(partition by department_id)) as "dept avg sal" from employees;



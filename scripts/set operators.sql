-- Set operators

--Union operator

select first_name, salary, commission_pct
from employees where salary > 12000
UNION
select first_name, salary, commission_pct
from employees where commission_pct is not null;

-- alternate way of writing the same
select first_name, salary, commission_pct
from employees where salary > 12000 or commission_pct is not null;


select first_name, salary, commission_pct
from employees where salary > 12000
UNION ALL
select first_name, salary, commission_pct
from employees where commission_pct is not null;

select first_name, salary, commission_pct
from employees where salary > 12000
INTERSECT
select first_name, salary, commission_pct
from employees where commission_pct is not null;

--alternate
select first_name, salary, commission_pct
from employees where salary > 12000 and commission_pct is not null;


-- list all employees who are not managers

select employee_id, first_name from employees

Minus

select employee_id, first_name from employees where employee_id in (select manager_id from employees);







-- subqueries

-- show all the employees earning more than the organization's avg salary

select avg(salary) from employees;

select * from employees where salary > 6461;

-- combine the two queries

select * from employees where salary > (select avg(salary) from employees); -- inner query gets executed first
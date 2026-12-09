-- subqueries (query within a query)

-- show all the employees earning more than the organization's avg salary

select avg(salary) from employees;
select * from employees where salary > 6461;

-- combine the two queries
select * from employees where salary > (select avg(salary) from employees); -- inner query gets executed first

-- show all the employyes working in the IT support department
select * from employees where department_id = 
    (select department_id from departments where lower(department_name) = 'finance');

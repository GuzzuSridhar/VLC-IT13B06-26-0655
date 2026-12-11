-- Correlated subquery example
select e1.first_name,
       e1.last_name,
       e1.salary,
       e1.department_id
  from employees e1
 where e1.salary > (
   select avg(e2.salary)
     from employees e2
    where e2.department_id = e1.department_id
);

/* columns from the outer query (e1) are used in the inner query (e2) 
to filter the results based on the average salary of employees in the same department. 
This is an example of a correlated subquery,
where the inner query depends on the outer query for its values.

1. columns from outr query can be used in the innerquery but not the other way around
*/
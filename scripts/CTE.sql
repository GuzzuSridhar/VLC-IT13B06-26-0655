--CTE (Common Table Expression) Example
with employeecte as (
   select employeeid,
          firstname,
          lastname,
          departmentid,
          salary
     from employees
    where salary > 50000
)
select first_name,
       salary
  from employeecte;
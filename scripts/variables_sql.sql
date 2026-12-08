-- Lesson 3
-- using variables in sql statement (query)

-- are very useful with PLSQL

-- variable can be used for the following
/*
    where clause
    orderby clause
    table name
    column name
*/

select first_name, &col_name from employees;
select * from employees where department_id = &id;
select * from &tab_name;
select * from &tab_name order by &ord_col_name;

-- && reuses the variable value that was inputted earlier
select first_name, &&cname from employees order by &cname; 
UNDEFINE cname


-- set verify on  (works only on sql plus)
-- define <Variable_name> = value (works on sqlplus only)
-- undefine <Variable_name> 
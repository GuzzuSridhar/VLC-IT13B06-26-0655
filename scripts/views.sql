-- Views

-- is also referred to as a stored query
-- is a database object

/*
 create or replace view  <view_name> as <select_ statement>;
*/

--simple view (created on a select statement with only one table)
create or replace view stud_view as
select sname, grade, major from students where grade > 10;

select * from stud_view;
 
-- insert into the table via the view
insert into stud_view (major,grade,sname) values ('Math',5,'alex');

-- complex view
create or replace view emp_reg_list as
select * from employees 
where
    department_id in 
    (select department_id from departments where location_id in 
    (select location_id from locations where country_id in 
    (select country_id from countries where region_id = 
    (select region_id from regions where lower(region_name) = 'americas' )
    )));
    
select * from emp_reg_list;

-- view with alias names in the query
-- cannot perform DML
create or replace view emp_alias_view as
select first_name || ' ' || last_name as "Full_name", salary*12 as "Annual_Salary" from employees;

desc emp_alias_view;

------------------
-- read only views
create or replace view read_view as
select employee_id, first_name,hire_date from employees where department_id = 10
with read only;

-- dict
desc user_views;
select view_name from user_views;
select text from user_views where lower(view_name) = 'stud_view'; -- get the select statement associated with the view.


-- drop all views
drop view emp_alias_view;
drop view emp_reg_list;
drop view stud_view;
drop view read_view;
drop view EMP_DETAILS_VIEW;
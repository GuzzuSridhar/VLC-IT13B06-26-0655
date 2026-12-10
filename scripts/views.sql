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

-- 

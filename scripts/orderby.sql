--Lesson 3 
--OrderBy clause

-- order by is used for sorting the records

select * from employees order by first_name; -- by default the sort is ascending
select * from employees order by first_name asc; -- mention that sort is ascending
select * from employees order by salary; -- by default the sort is ascending
select * from employees order by salary asc; -- mention that sort is ascending


-- descending sort
select * from employees order by first_name desc ; 
select * from employees order by salary desc; 
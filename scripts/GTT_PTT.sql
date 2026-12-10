--GTT and PTT

-- Global temporary table
-- Private temporary table

--Step 1
create global temporary table temp_tab (
    emp_id number,
    name varchar2(10),
    salary number(5,2))
    on commit delete rows; --(or) on commit preserve rows
    
--Step 2
insert into temp_tab values (100,'Alex',100);
insert into temp_tab values (100,'Alex',100);
insert into temp_tab values (100,'Alex',100);

--Step 3
select * from temp_tab;

--Step 4
commit;

--Step 5 
select * from temp_tab; -- table will be empty

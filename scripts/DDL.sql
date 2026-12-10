--DDL (Data Definition Language)
-- CREATE ALTER DROP
-- All DDL statement issue a commit immplicitly

-- Create Statement
-- Used to create Database objects
-- TABLE VIEW SEQUENCE INDEX SYNONYM

-- Naming Rules for Tables and Columns
-- Begin with a letter
-- max length of 128 characters
-- Allowed characters - A-Z , a-z, 0-9, _, $, #
-- for every user the table name has to be unique
-- no oracle reserved names allowed  (select, insert)

-- Syntax for create table
/*
CREATE TABLE [schema.]table
          (column datatype [DEFAULT expr][, ...]);
*/

create table students 
(
    stud_id number(2),
    sname varchar2(20),
    grade number(1),
    major varchar2(20),
    joined_on date default sysdate
);

insert into students (stud_id,sname,grade,major) values (99,'mystud',9,'Math'); -- ignoring the value for joined_on

/*
Datatypes available
    Varchar2(size) -- variable Length character data
    char(size) - fixed length character data
    Number(p, s)- Variable length numeric data
    Date - date and time
    Long -- variable Length character data (up to 2GB)
    CLOB -- Character Large Object -- 4 GB
    BLOB -- Binary Large Object - 4 GB
    Boolean -- true false
*/

-- char and varchar

create table char_test (char_col char(4),var_col varchar2(4));

desc char_test;

insert into char_test
values
('ab','ab'),
('abc','abc'),
('abcd','abcd');

select * from char_test;
select char_col, length(char_col), var_col, length(var_col) from char_test;

drop table char_test;

----------------------------------------------------
-- table with boolean Types
create table test_bool
(id number, b1 boolean, b2 boolean);

-- insert booleans
insert into TEST_BOOL values (1,'true', 'false'),(2,'yes', 'no'),(3,'y', 'n'); 

select * from test_bool;

drop table test_bool;

----------------------------------------

-- default for booleans
create table test_null(id number, name varchar2(20) default on null for insert and update 'Missing Info');
insert into test_null values(1,null),(3,'test');
select * from test_null;

drop table test_null;

---------------------------------------------

--Constraints
/*
    Primary Key
        1. A table can have only one primary key
        2. Can be applied to on or more columns
        3. Applies a UNIQUE and NOT NULL constraints to the column
    Unique
    Not Null
    Check
    Foreign Key
    
1. the constraints can be added in create or alter statements
*/

-- Drop emp and dept tables
drop table emp;
drop table dept;

-- create emp table with constraints
create table emp (
    emp_id number constraint emp_pk primary key, 
    ename varchar2(25) not null,
    email varchar2(50) unique,
    salary number(8,2) check(salary >1000),
    deptno number(2) references dept(deptno)
    
);

-- create department table with constraints
create table dept(
    deptno number(2) primary key,
    dname varchar2(75) not null
);


-- see the constraints in the users schema
desc user_constraints;
desc user_cons_columns;
desc user_tables;
select table_name from user_tables;

select constraint_name, constraint_type, search_condition from user_constraints where lower(table_name) = 'emp'; 
select constraint_name, constraint_type from user_constraints where lower(table_name) = 'emp'; 

-- the system assigns a name to constraint if unnamed

-- insert department
insert into dept values(10,'Sales');
-- insert employee
insert into emp values(101, 'John',1001,20);

----------------------
-- create composite constraints
-- always created at table level
create table test_composite(id number, name varchar2(10), constraint comp_key primary key(id,name));

-- combination of the columns values is not allowed
desc test_composite;

rollback;

insert into test_composite values
(10,'abc');


-----------------
-- Alter table statements
    -- add columns to existing table
        alter table emp add (comm number(3));
        desc emp;
    -- modify existing columns (change column's datatype, size, default value)
        alter table emp modify (ename char(25)); 
        alter table emp modify (ename number); -- will not apply if there is data in the column
        
        alter table emp modify (email varchar2(100));
        
        alter table emp modify(comm default 0);
        
    -- rename columns
        alter table emp rename column comm to bonus;
        
    -- drop columns
        alter table emp drop column bonus;
        
    --mark columns as unused
        alter table emp set unused (email); -- can also mark multiple columns
        -- the columns is no longer allowed in query or DML operations
        select ename, email from emp;
        --drop unused columns
        alter table emp drop unused columns;
    
    -- add constraints
        alter table dept add constraint chk_dno check (deptno > 0);
    -- drop constraints
        alter table dept drop constraints chk_dno;
        
    -- mark table as read only
        alter table dept read only;
        -- no DML allowed
        insert into dept values(20,'Admin');
        -- allow write
        alter table dept read write;
        
--------------------------

-- drop statement
drop table emp;
drop table dept; -- not allowed if there are references in child tables

--ignoring the constraints permanently and drop the table. Allowing the child table to exist on its own
drop table dept cascade constraints;

-- purge command to delete tables permanently
drop table <table_name> purge; -- removes permanently (no undo possible)

show recyclebin;
purge recyclebin; -- remove all tables in the bin

purge table char_test; -- remove individual table from bin



        







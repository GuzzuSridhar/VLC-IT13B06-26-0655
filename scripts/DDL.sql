--DDL (Data Definition Language)
-- CREATE ALTER DROP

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



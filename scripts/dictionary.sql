-- (Data) Dictionary

-- Meta data

desc dictionary;
select count(*) from dictionary;

-- tables with a prefix of user_ are for the objects owned by the user
-- tables with a prefix of all_ are for the objects that allowed access to the user (granted)

select count(*) from dictionary where lower(table_name) like 'user%';
select table_name from dictionary where lower(table_name) like 'user%';


select count(*) from dictionary where lower(table_name) like 'all%';
select table_name from dictionary where lower(table_name) like 'all%';

-- common dict tables
desc user_tables; -- table data
desc all_tables;

desc user_tab_columns; -- column data
desc all_tab_columns;

desc user_constraints; -- constraints data
desc all_constraints;
desc user_cons_columns;
desc all_cons_columns;

-- comments on tables
comment on table students is 'student information';
-- read comment
desc user_tab_comments;
select comments from user_tab_comments where upper(table_name) = 'STUDENTS';




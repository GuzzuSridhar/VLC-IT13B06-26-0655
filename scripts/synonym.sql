-- other DB objects
-- sequence, index, synonym

-- Synonym
-- creates  a alias name to the db object
-- when accessing tables / objects from other users.

create synonym stud  for students;

desc stud;

grant select on students to sqlstudent02;
grant select on students to sqlstudent03;
grant select on students to sqlstudent04;
grant select on students to sqlstudent05;
grant select on students to sqlstudent06;
grant select on students to sqlstudent07;
grant select on students to sqlstudent08;
grant select on students to sqlstudent09;

desc sqlstudent10.students;
create synonym stud for sqlstudent10.students;

-- no alter statement
--instead use the 'create or replace synonym <synonym_name> for <table_name>'

-- dictionary

desc user_synonyms;

drop synonym stud;



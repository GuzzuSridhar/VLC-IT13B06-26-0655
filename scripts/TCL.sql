-- TCL
-- Transaction Control Language 
-- applies to all DML statements only

-- commit , rollback, savepoint

-- insert a record into emp;

insert into emp (last_name, email, hire_date, job_id) values ('test','test@test.com',to_date('10-12-2024','DD-MM-YYYY'),'test');

-- commit or roll back to finalize the entry
rollback;
insert into emp (last_name, email, hire_date, job_id) values ('testagain','test@test.com',to_date('10-12-2024','DD-MM-YYYY'),'test');
commit;

delete emp;

-- savepoints
insert into emp (last_name, email, hire_date, job_id) values ('test1','test@test.com',to_date('10-12-2024','DD-MM-YYYY'),'test');
savepoint after_first_rec;
insert into emp (last_name, email, hire_date, job_id) values ('test2','test@test.com',to_date('10-12-2024','DD-MM-YYYY'),'test');
savepoint after_second_rec;
insert into emp (last_name, email, hire_date, job_id) values ('test3','test@test.com',to_date('10-12-2024','DD-MM-YYYY'),'test');
savepoint after_third_rec;
insert into emp (last_name, email, hire_date, job_id) values ('test4','test@test.com',to_date('10-12-2024','DD-MM-YYYY'),'test');
savepoint after_fourth_rec;

-- only a rollback to the savepoint is allowed no commit to a savepoint
-- only statements allowed are
-- commit (commits all 4 inserts)
-- rollback (rollback all 4 inserts)
-- rollback to <savepoint_name> does the rollback to a specific savepoint.

commit;
rollback;
rollback to after_first_rec;

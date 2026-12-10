-- other DB objects
-- sequence, index, synonym

-- Working with a sequence
/*
 is a database object that generates a sequence of numeric values
 used for inserting values into primary key columns
 use the sequence as a dfault value of a column
*/

-- create a simple sequence with default values
create sequence test_seq;

desc user_sequences;
select min_value,max_value, increment_by from user_sequences where lower(sequence_name) = 'test_seq';

-- pseudo columns available to work with sequences
-- currval and nextval
select test_seq.nextval from dual;
select test_seq.currval from dual;

create table test_seq_tab(id number primary key);
Alter table test_seq_tab modify(id default test_seq.nextval);
Alter table test_seq_tab add(name char(2));
insert into test_seq_tab(name) values('a');
select * from test_seq_tab;
rollback;
    -- rollback may break the series of sequence in a table's column
drop table test_seq_tab purge;
drop sequence test_seq;

-- restart the sequence
alter sequence test_seq restart;

-- Custom sequence with other parameters 
create sequence order_seq
start with 1000
increment by 10
 maxvalue 100000
 cycle;
 
select order_seq.nextval;
select order_seq.currval;
drop sequence order_seq;

-- negative sequence
create sequence neg_seq
start with 1000
increment by -1
minvalue 0
maxvalue 1000;

select neg_seq.nextval;
select neg_seq.currval;
drop sequence neg_seq;



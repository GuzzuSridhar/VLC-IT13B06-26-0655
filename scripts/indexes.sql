-- Index
-- objects created on columns
-- increase the performace of the queries (select statements).

/*
Syntax
create [unique] index <index_name> on <table_name> (column_name[,column_name]);
*/

-- Key considerations while creating indexes.
 -- choose columns that are frequently used in the search conditions (where clause)
 -- Implicit indexes are created 
    -- when a primary key is added
    -- when a unique constraint is added to a column
create index test_idx on students(major);

-- dict tables
desc user_indexes;
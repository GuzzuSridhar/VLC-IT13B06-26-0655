-- DCL
-- Data control Language

-- Change password of a user

Alter user <User_name> identified by <new_password>; -- if being changed by the admin
Alter user <User_name> identified by <new_password> replace <old_password>; -- if done be user logged in
Alter user sqlstudent10 identified by "Vlc_Student10##" replace "Vlc_Student10#";

-- Create a user
create user <User_name> identified by <password>;

-- permissions to login and work
/*
grant session to <user_name>;
grant create session to <user_name>;
grant unlimited / size tablespace on <table_space_name> to <user>;
grant create table to <user_name>;
grant create sequence to <user_name>;
*/

-- grant permissions on your own objects to other users
/*
grant privilege | all
on <object>
to <user>
[with grant option];
*/



-- create table employe 
--   (id serial, name varchar(100), age int);

-- renaming table name
-- alter table employe
-- rename to employee
  
-- Add a column
-- alter table employee
-- add column email varchar(50);

-- Drop a column
-- alter table employee
-- drop column email;

-- Renaming a column
-- alter table employee
-- rename column name to username;

-- Modifying constraint
-- alter table 
--   employee
-- alter column
--   username
-- type
--   varchar(20);

-- Add constraint
-- alter table employee
-- alter column email set not null;

-- drop constraint
-- alter table employee
-- alter column email drop not null;

-- set default value
insert into employee (username, age, email)
values ('fahim', 23, 'fahim@mail.com');
-- alter table employee
-- alter column email set default 'example@mail.com';

-- remove default value
alter table employee
alter column email drop default;

-- Add constraint (table level constraint)
alter table employee
 add constraint unique_employee_email unique(email);

alter table employee
 add constraint pk_employee_id primary key(id);

-- Drop constraint (table level constraint)
alter table employee
 drop constraint unique_employee_email;

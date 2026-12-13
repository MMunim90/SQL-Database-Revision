-- DATABASE CREATION & DELETION

-- Create a new database
-- create database LerningCenter;

-- Delete (drop) a database completely
-- drop database lerningcenter;

-- TABLE CREATION
-- Create a new table
-- create table students(
--   id serial,
--   name varchar(50),
--   age int,
--   isActive boolean,
--   dob date
-- );

-- TABLE DELETION & CLEARING
-- Delete (drop) the table permanently
-- drop table students;

-- Drop + recreate if already exists (safe way)
-- drop table if exists students;



-- Primary Key (unique identifier)
-- NOT NULL (must have a value)
-- UNIQUE (no duplicate values allowed)
-- CHECK (condition must be true)
-- DEFAULT (auto value if not given)
-- FOREIGN KEY (must exist in another table)

-- create table students(
--   id serial primary key,
--   username varchar(20) not null,
--   email varchar(100) unique,
--   age smallint check (age >= 18),
--   isActive boolean default true
-- );

-- drop table students;

-- create table students(
--   id serial,
--   username varchar(20) not null,
--   email varchar(100),
--   age smallint check (age >= 18),
--   isActive boolean default true,

--   primary key(id),
--   unique(username, email)
-- );



-- create a table 
-- create table person(
--   id serial primary key,
--   username varchar(20) unique,
--   email varchar(100) unique,
--   age int check (age >= 20),
--   isActive boolean default true
-- );

-- single-row insert
-- insert into
--   person (id, username, email, age)
-- values
--   (2, 'munim', 'munim@mail.com', 25);

-- select * from person;

-- multi-row insert
-- insert into
--   person (username, email, age)
-- values
--   ('munim', 'munim@mail.com', 25);
--   ('rahim', 'rahim@mail.com', 28),
--   ('karim', 'karim@mail.com', 29),

-- without column insert
insert into
  person
values
  ('munim', 'munim@mail.com', 25);
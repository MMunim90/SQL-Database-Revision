-- Scaler functions
-- upper, lower, concat, length

select upper(first_name) as uppercase_first_name, first_name, age, country
  from students;

select lower(first_name) as lowercase_first_name, first_name, age, country
  from students;

select concat(first_name, ' ', last_name) as "Full Name", first_name, last_name, country
  from students;

select length(first_name) as length_of_first_name, first_name, age, country
  from students;



-- aggregate functions
-- avg, max, min, sum, count

select avg(age) as Average_Age from students;

select max(age) as Max_Age from students;

select min(age) as Min_Age from students;

select sum(age) as sum_of_age from students;

select count(first_name) as total_name from students;

select count(*) as total_row_in_table from students;
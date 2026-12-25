select * from students;

-- Count average age of country
select country, avg(age) from students
group by country;

-- Count students by country
select country, count(*) from students 
group by country;


-- Count students by grade
select grade, count(*) from students
group by grade;


-- having
-- courses with more than 2 students
select course, count(*) from students 
  group by course having count(*) > 2;


-- countries where average student age is greater then 21
select country, avg(age) from students 
  group by country having avg(age) > 21;


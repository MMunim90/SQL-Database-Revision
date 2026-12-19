-- create table
CREATE TABLE students (
  student_id SERIAL PRIMARY KEY,
  first_name VARCHAR(50) not null,
  last_name VARCHAR(50) not null,
  age INT,
  grade CHAR(2),
  course VARCHAR(50),
  email VARCHAR(100) unique,
  dob DATE,
  blood_group VARCHAR(5),
  country VARCHAR(50)
  )

-- Insert data
INSERT INTO students (
    first_name,
    last_name,
    age,
    grade,
    course,
    email,
    dob,
    blood_group,
    country
)
VALUES
('Shahan', 'Al Munim', 22, 'A+', 'Computer Science', 'shahan@example.com', '2004-05-15', 'B+', 'Bangladesh'),
('Rahim', 'Ahmed', 21, 'A', 'Mathematics', 'rahim@example.com', '2005-02-10', 'O+', 'Bangladesh'),
('Karim', 'Hasan', 23, 'B+', 'Physics', 'karim@example.com', '2003-08-20', 'A+', 'Bangladesh'),
('Nusrat', 'Jahan', 20, 'A+', 'Biology', 'nusrat@example.com', '2006-01-12', 'AB+', 'Bangladesh'),
('Sadia', 'Islam', 22, 'A', 'Computer Science', 'sadia@example.com', '2004-11-25', 'O-', 'Bangladesh'),
('Tanvir', 'Hossain', 24, 'B', 'Electrical Engineering', 'tanvir@example.com', '2002-06-18', 'B+', 'Bangladesh'),
('Mehedi', 'Hasan', 21, 'A-', 'Software Engineering', 'mehedi@example.com', '2005-03-22', 'A-', 'Bangladesh'),
('Ayesha', 'Rahman', 19, 'A+', 'English', 'ayesha@example.com', '2007-04-05', 'O+', 'Bangladesh'),
('Fahim', 'Chowdhury', 23, 'B+', 'Computer Science', 'fahim@example.com', '2003-09-14', 'AB+', 'Bangladesh'),
('Mim', 'Akter', 20, 'A', 'Business Administration', 'mim@example.com', '2006-07-30', 'B-', 'Bangladesh'),
('Arif', 'Mahmud', 22, 'B+', 'Mathematics', 'arif@example.com', '2004-12-08', 'O+', 'India'),
('Samiha', 'Sultana', 21, 'A+', 'Economics', 'samiha@example.com', '2005-05-19', 'A+', 'Bangladesh'),
('Rakib', 'Uddin', 25, 'B', 'Civil Engineering', 'rakib@example.com', '2001-10-11', 'B+', 'Bangladesh'),
('Tanjim', 'Islam', 20, 'A-', 'Computer Science', 'tanjim@example.com', '2006-02-17', 'O-', 'Bangladesh'),
('Farzana', 'Yasmin', 22, 'A', 'Chemistry', 'farzana@example.com', '2004-07-21', 'AB-', 'Pakistan'),
('Sakib', 'Alam', 23, 'B+', 'Software Engineering', 'sakib@example.com', '2003-04-09', 'A+', 'Bangladesh'),
('Nabila', 'Khan', 19, 'A+', 'Biology', 'nabila@example.com', '2007-09-16', 'O+', 'Nepal'),
('Imran', 'Hossain', 24, 'A-', 'Physics', 'imran@example.com', '2002-03-27', 'B-', 'Bangladesh'),
('Jannat', 'Ara', 21, 'B+', 'English', 'jannat@example.com', '2005-08-13', 'AB+', 'Bangladesh'),
('Shakib', 'Rahman', 22, 'A', 'Computer Science', 'shakib@example.com', '2004-01-29', 'O+', 'Bangladesh'),
('Rifat', 'Ahmed', 20, 'B', 'Mathematics', 'rifat@example.com', '2006-06-07', 'A+', 'India'),
('Sumaiya', 'Akter', 23, 'A+', 'Business Administration', 'sumaiya@example.com', '2003-11-18', 'B+', 'Bangladesh'),
('Hasib', 'Miah', 21, 'A-', 'Electrical Engineering', 'hasib@example.com', '2005-12-02', 'O-', 'Bangladesh'),
('Tania', 'Sarker', 22, 'B+', 'Chemistry', 'tania@example.com', '2004-09-23', 'AB+', 'Sri Lanka'),
('Mahin', 'Kabir', 24, 'A', 'Civil Engineering', 'mahin@example.com', '2002-02-14', 'A-', 'Bangladesh'),
('Anika', 'Tasnim', 20, 'A+', 'Computer Science', 'anika@example.com', '2006-10-05', 'O+', 'Bangladesh'),
('Nayeem', 'Islam', 23, 'B', 'Economics', 'nayeem@example.com', '2003-05-28', 'B+', 'Pakistan'),
('Priya', 'Sharma', 21, 'A-', 'Biology', 'priya@example.com', '2005-07-12', 'AB-', 'India'),
('Omar', 'Faruk', 25, 'B+', 'Software Engineering', 'omar@example.com', '2001-12-19', 'O+', 'Bangladesh'),
('Mariya', 'Begum', 19, 'A', 'English', 'mariya@example.com', '2007-03-08', 'A+', 'Bangladesh');


-- "" use for column, '' use for value

-- Using SELECT
-- select * from students;
select first_name, age from students;

-- Coulumn Alias
select first_name as firstname from students;
select first_name as "First Name", age as user_age from students;

-- Sorting 
select first_name, blood_group, country, age 
from students
order by student_id desc;

-- Distinct
select distinct course from students;

-- Filter data
-- = Operator
-- select students from the Bangladesh
select first_name, age, course, country from students
where country = 'Bangladesh';

-- select students with 'A' grade in Physics
select * from students
where grade = 'A';


-- select students with a specific blood group('A+')
select first_name, age, blood_group from students
where blood_group = 'A+';

-- OR operator
-- select students from the Bangladesh or from Pakistan
select first_name, country from students
where country = 'Bangladesh' or country = 'Pakistan';


-- select students with a grade of 'A' or 'B' in Mathematics or Computer Science
select first_name, course, grade, country from students
where (grade = 'A' or grade = 'B') 
  and (course = 'Mathematics' or course = 'Computer Science');



-- AND Operator
-- select students from the Bangladesh and the age is 20
select * from students
where country = 'Bangladesh' and age = 20;


-- select students from the Bangladesh or from Pakistan and the age is 20
select first_name, age, country from students
where (country = 'Bangladesh' or country = 'Pakistan') 
  and age = 20;


-- Comparison operators
-- select students older than 20
select * from students
where age <= 20;


-- select strudents which are not from India
select first_name, country from students
where country != 'India';
-- != can be written as <>
select first_name, country from students
where country <> 'Nepal';


-- select students whose age is between 20 and 22.
select first_name, age from students
where age between 20 and 23;


-- see age gap in all students
select distinct age from students
order by age desc;


-- select students whose dob is between 2001 to 2005
select first_name, age, dob from students
where dob between '2001-01-01' and '2004-12-31';


-- select students from Bangladesh, India, or Pakistan.
-- select first_name, country from students
-- where country = 'Bangladesh' or country = 'India' or country = 'Nepal';

-- or we can write this query like this
select first_name, country from students
where country in ('Bangladesh', 'Nepal', 'India');

-- select students enrolled in 'Physics', 'Mathematics', or 'Biology'.
select first_name, course from students
where course in ('Physics', 'Mathematics', 'Biology');

-- like operator
-- select students whose first name starts with 'A'.
select first_name, age from students
where first_name like 'A%';

-- select students whose first name starts with 'M' and name has at most 5 character.
select first_name, age from students
where first_name like 'M____';

-- select students whose first name ends with 'n'.
select first_name, age from students
where first_name like '%n';

-- another examples
select first_name, age from students
where first_name like '%a_';


select first_name, email from students
where email like 'S%';


-- Ilike operator
select first_name, email from students
where email Ilike 'S%';


-- select students whose last name ends with 'n'.
select last_name, age from students
where last_name like '%n';


-- NOT operator
-- select students who are not from Bangladesh
select first_name, country from students
where not country = 'Bangladesh';

-- select students whose grade is not 'A'.
select first_name, course, grade from students
where not grade = 'A';


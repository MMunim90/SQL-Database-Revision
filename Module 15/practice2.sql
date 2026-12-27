create table students(
  student_id serial primary key,
  first_name varchar(50) not null,
  last_name varchar(50) not null,
  email varchar(100) not null,
  phone varchar(20),
  country varchar(50) not null,
  enrollment_date date not null
);


create table courses (
  course_id serial primary key,
  course_title varchar(150) not null,
  category varchar(50) not null,
  price decimal(10, 2) not null,
  instructor varchar(100) not null,
  published_year int not null
);


create table enrollments(
  enrollment_id serial primary key,
  student_id int references students(student_id) not null,
  course_id int references courses(course_id) not null,
  enrollment_date date not null, 
  progress_percentage int,
  paid_amount decimal(10, 2) not null
);


INSERT INTO students (
    student_id,
    first_name,
    last_name,
    email,
    phone,
    country,
    enrollment_date
)
VALUES
(1, 'Rahim', 'Uddin', 'rahim@email.com', '01711111111', 'Bangladesh', '2023-01-10'),
(2, 'Karim', 'Ahmed', 'karim@email.com', NULL, 'Bangladesh', '2023-01-15'),
(3, 'Sara', 'Khan', 'sara@email.com', '01822222222', 'Pakistan', '2023-02-01'),
(4, 'John', 'Smith', 'john@email.com', NULL, 'USA', '2023-02-10'),
(5, 'Emma', 'Brown', 'emma@email.com', '01933333333', 'UK', '2023-02-20'),
(6, 'Ayaan', 'Ali', 'ayaan@email.com', NULL, 'India', '2023-03-05'),
(7, 'Lina', 'Rahman', 'lina@email.com', '01644444444', 'Bangladesh', '2023-03-12'),
(8, 'Mark', 'Taylor', 'mark@email.com', NULL, 'Australia', '2023-03-25'),
(9, 'Sophia', 'Lee', 'sophia@email.com', '01555555555', 'USA', '2023-04-01'),
(10, 'Daniel', 'Martinez', 'daniel@email.com', NULL, 'Spain', '2023-04-10');


INSERT INTO courses (
    course_id,
    course_title,
    category,
    price,
    instructor,
    published_year
)
VALUES
(1, 'Complete SQL Bootcamp', 'Database', 49.99, 'John Carter', 2021),
(2, 'Advanced JavaScript', 'Programming', 59.99, 'Sarah Miller', 2020),
(3, 'Python for Data Science', 'Data Science', 69.99, 'David Kim', 2022),
(4, 'Web Development with React', 'Programming', 54.99, 'Emily Stone', 2021),
(5, 'Machine Learning Basics', 'AI', 79.99, 'Andrew Ng', 2019),
(6, 'Cloud Computing Fundamentals', 'Cloud', 64.99, 'James Allen', 2020),
(7, 'UI/UX Design Essentials', 'Design', 39.99, 'Laura Scott', 2022),
(8, 'DevOps for Beginners', 'DevOps', 74.99, 'Michael Brown', 2023);


INSERT INTO enrollments (
    enrollment_id,
    student_id,
    course_id,
    enrollment_date,
    progress_percentage,
    paid_amount
)
VALUES
(1, 1, 1, '2023-05-01', 80, 49.99),
(2, 2, 2, '2023-05-03', NULL, 59.99),
(3, 3, 3, '2023-05-05', 60, 69.99),
(4, 4, 1, '2023-05-07', 100, 49.99),
(5, 5, 4, '2023-05-10', 40, 54.99),
(6, 6, 5, '2023-05-12', NULL, 79.99),
(7, 7, 2, '2023-06-01', 90, 59.99),
(8, 8, 6, '2023-06-02', 30, 64.99),
(9, 9, 3, '2023-06-03', 70, 69.99),
(10, 10, 7, '2023-06-04', NULL, 39.99),
(11, 1, 8, '2023-06-05', 20, 74.99),
(12, 2, 1, '2023-06-06', 50, 49.99),
(13, 3, 6, '2023-06-07', NULL, 64.99),
(14, 4, 4, '2023-06-08', 85, 54.99),
(15, 5, 5, '2023-06-09', 60, 79.99);


-- first question
select first_name, coalesce(phone, 'Not Provided') as Phone_number
  from students;


-- second question
select * from courses
order by price desc
limit 5;


-- third question
select * from courses
limit 3 offset 3 * 1;


select * from courses;
-- fourth question
update courses set price = price + (price / 10)
  where category = 'Programming';


select * from enrollments;
-- fifth question
delete from enrollments
where progress_percentage is null;


-- sixth question
select category, sum(paid_amount) from courses as c
join enrollments as e on e.course_id = c.course_id
group by category;


-- seventh question
select category, avg(price) from courses
group by category
  having avg(price) > 60;


-- eighth question
select c.course_title, count(e.student_id) as total_enrolled
from courses as c
left join enrollments as e 
on e.course_id = c.course_id
group by course_title;


-- tenth question
select concat(s.first_name, ' ', s.last_name) as Full_Name, course_title, paid_amount
from enrollments as e
inner join students as s on s.student_id = e.student_id
inner join courses as c on c.course_id = e.course_id;


-- eleventh question
select s.first_name, c.course_title from students as s
left join enrollments as e on s.student_id = e.student_id
left join courses as c on c.course_id = e.course_id;


select * from students;
select * from courses;
select * from enrollments;


-- twelveth question
select c.course_title, s.first_name from enrollments as e
right join courses as c on c.course_id = e.course_id
left join students as s on s.student_id = e.student_id;


-- thirteen question
select s.first_name, c.course_title from students as s
full join enrollments as e on s.student_id = e.student_id
full join courses as c on c.course_id = e.course_id;


-- forteenth question
select extract(year from enrollment_date) as enrolled_year, count(enrollment_date)
from enrollments
group by enrolled_year;


-- fifteenth question
select course_title, avg(progress_percentage) as average_progress_percentage 
from enrollments as e
join courses as c on e.course_id = c.course_id
group by course_title;
select null <> null;


INSERT INTO students (
    first_name,
    last_name,
    age,
    grade,
    course,
    dob,
    blood_group,
    country
)
VALUES
('Mia', 'Hasan', 22, 'A+', 'Computer Science', '2004-05-15', 'B+', 'Bangladesh');


-- select * from students
-- where email is not null;


-- coalesce function
select coalesce(2);
select coalesce(null, 2);
select coalesce(2, null);
select coalesce(null, null, 2);
select coalesce(null, null, 2, 3);
select coalesce(null, null, 3, 2);

select first_name, age, coalesce(email, 'Not Provided') as email from students;
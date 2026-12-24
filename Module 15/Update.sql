-- Update

select * from students;


update students set email = 'example@mail.com'
  where email is null;

update students set last_name = 'Billah', age = 24
where student_id = 11;

update students set grade = 'A+'
where student_id in (13, 14);



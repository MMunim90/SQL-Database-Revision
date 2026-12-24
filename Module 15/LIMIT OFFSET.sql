-- limit, offset

select * from students
  limit 3;

select * from students
where country in ('Bangladesh', 'Nepal', 'Pakistan')
  limit 5;

select * from students limit 5 offset 5 * 0;
select * from students limit 5 offset 5 * 0;
select * from students limit 5 offset 5 * 2;





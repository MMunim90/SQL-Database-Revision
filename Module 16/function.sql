
-- count total employee number by function and return it
create function emp_count()
returns int
language sql
as
$$
  select count(*) from employees;
$$

select emp_count()

    

-- delete employee by id and dont return anything
create function delete_emp_id(emp_id int)
returns void
language sql
as
$$
  delete from employees where employee_id = emp_id
$$


select delete_emp_id(26)



-- procedure
create procedure delete_emp_by_id(emp_id int)
language plpgsql
as
$$
  begin
    delete from employees where employee_id = emp_id;
  end;
$$

drop procedure delete_emp_by_id;

call delete_emp_by_id(19)


-- --------------------------------------

create procedure increase_low_salary(department_name varchar(50))
language plpgsql
as
$$
  declare
  avg_salary int;
  begin
    select avg(salary) from employees
    where department = department_name
  end;
$$

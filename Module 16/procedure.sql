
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

create procedure increase_low_salary(provided_department_name varchar(50))
language plpgsql
as
$$
  declare
  avg_salary int;
  begin
  
    -- first step
    select round(avg(e.salary)) into avg_salary from employees as e
    join departments as d on e.department_id = d.department_id
    where d.department_name = provided_department_name;

    -- second step
    update employees as e set salary = salary * 1.1 from departments as d
    where e.department_id = d.department_id 
    and d.department_name = provided_department_name 
    and e.salary < avg_salary;
  
  end;
$$


drop procedure increase_low_salary;

-- select round(avg(salary)) from employees as e
-- join departments as d on e.department_id = d.department_id
-- where department_name = 'HR';


call increase_low_salary('IT')

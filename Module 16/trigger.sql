
-- create trigger trigger_name
-- {before | after | instead of} {insert | update | delete | truncate}
-- on table_name
-- [for each row]
-- execute function function_name();


create function
delete_emp_id (emp_id int) return void language sql as 
$$
  delete from employees where id = emp_id  
$$


create table employee_logs (
  id serial primary key,
  emp_name varchar(100),
  action varchar(25),
  action_time timestamp default now()
);

drop table employee_logs;

create trigger save_employee_delete_logs
after delete
on employees
for each row
execute function log_employee_deletion();

-- drop trigger if exists save_employee_delete_logs on employees;

  
create function log_employee_deletion()
returns trigger -- returns trigger because this function use on a trigger
language plpgsql
as
$$
begin
  insert into employee_logs(emp_name, action) values (old.employee_name, 'delete');
  return old;
end;
$$

-- drop function log_employee_deletion;

  
select delete_emp_id(22)
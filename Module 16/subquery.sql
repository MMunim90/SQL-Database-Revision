
create table employees(
  id serial primary key,
  name varchar(50),
  department varchar(50),
  salary int
);

INSERT INTO employees (name, department, salary)
VALUES
('Rahim Ahmed', 'IT', 55000),
('Karim Hasan', 'HR', 45000),
('Sadia Islam', 'Finance', 65000),
('Nusrat Jahan', 'Marketing', 52000),
('Tanvir Hossain', 'Sales', 40000),
('Mehedi Hasan', 'Engineering', 80000),
('Farhana Akter', 'IT', 75000),
('Arif Chowdhury', 'HR', 48000),
('Sabbir Rahman', 'Finance', 70000),
('Jannatul Ferdous', 'Marketing', 58000),
('Imran Khan', 'Engineering', 90000),
('Rifat Hossain', 'Sales', 43000),
('Mim Akter', 'Customer Support', 38000),
('Shakib Hasan', 'IT', 95000),
('Anika Rahman', 'Finance', 62000),
('Fahim Ahmed', 'Engineering', 85000),
('Rashed Karim', 'Sales', 47000),
('Tania Sultana', 'Marketing', 60000),
('Mahmudul Hasan', 'Customer Support', 42000),
('Sumaiya Akter', 'HR', 50000);


-- find the highest salary
select max(salary) from employees;

-- find which employee gets the highest salary
select * from employees
where salary = (select max(salary) from employees)

-- find employees who earn more than the average salary
select * from employees
where salary > (select avg(salary) from employees);

-- name of the employee who gets the highest salary in the HR department
select name from employees
where salary = (select max(salary) from employees
  where department = 'HR'  
);





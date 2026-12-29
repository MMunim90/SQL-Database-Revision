-- employee table
create table employees(
  employee_id serial primary key,
  employee_name varchar(50),
  department_id int references departments(department_id),
  salary decimal(10, 2),
  hire_date date
);


-- department table
create table departments(
  department_id serial primary key,
  department_name varchar(50)
);


drop table employees;
drop table departments;


INSERT INTO departments (department_name)
VALUES
('IT'),
('HR'),
('Finance'),
('Marketing'),
('Sales'),
('Engineering'),
('Customer Support'),
('Administration'),
('Research'),
('Quality Assurance');


INSERT INTO employees
(employee_name, department_id, salary, hire_date)
VALUES
('Abdur Rahman', 1, 55000.00, '2022-01-15'),
('Nabila Islam', 1, 65000.00, '2021-06-20'),
('Sakib Ahmed', 2, 45000.00, '2023-03-10'),
('Mariya Akter', 2, 48000.00, '2022-08-12'),
('Hasan Mahmud', 3, 70000.00, '2020-11-05'),
('Tanjim Hossain', 3, 60000.00, '2021-09-18'),
('Sumaiya Rahman', 4, 52000.00, '2023-01-25'),
('Fahim Chowdhury', 4, 58000.00, '2022-04-14'),
('Rafiul Islam', 5, 40000.00, '2024-02-01'),
('Jannat Ara', 5, 43000.00, '2023-07-19'),
('Shahriar Khan', 6, 80000.00, '2019-05-22'),
('Mehedi Hasan', 6, 75000.00, '2020-10-11'),
('Tasmia Noor', 7, 38000.00, '2024-01-08'),
('Rakib Hossain', 7, 42000.00, '2022-12-03'),
('Anika Sultana', 8, 50000.00, '2021-03-16'),
('Imran Kabir', 8, 47000.00, '2023-09-21'),
('Rashed Karim', 1, 90000.00, '2018-07-30'),
('Tania Sultana', 3, 85000.00, '2019-12-15'),
('Mahmudul Hasan', 6, 95000.00, '2017-04-09'),
('Sumaiya Akter', 5, 46000.00, '2024-05-17'),
('Arman Hossain', 9, 85000.00, '2021-02-15'),
('Nusrat Jahan', 9, 78000.00, '2022-07-10'),
('Sabbir Ahmed', 10, 62000.00, '2023-04-20'),
('Farzana Akter', 10, 68000.00, '2022-11-05'),
('Riyad Hasan', 2, 52000.00, '2023-06-15'),
('Moumita Rahman', 4, 61000.00, '2022-09-20'),
('Tanvir Ahmed', 6, 88000.00, '2020-03-12'),
('Sadia Akter', 9, 92000.00, '2021-08-25'),
('Fardin Islam', 10, 65000.00, '2024-01-10'),
('Mahiya Sultana', 7, 44000.00, '2023-11-05');


-- 1. INNER JOIN to retrieve employee and department information:
-- select * from employees  as e
-- inner join departments as d
-- on e.department_id = d.department_id;

-- or

select * from employees 
inner join departments
using(department_id);

-- 2. show department name with average salary:
select department_name, round(avg(salary)) from employees
inner join departments
using(department_id)
group by department_name;

-- 3. count employees in each department:
select department_name, count(*)
from employees
inner join departments using(department_id)
group by department_name;

-- 4. find the department name with the highest average salary:
select department_name, round(avg(salary)) as avg_salary
from employees
inner join departments
using(department_id)
group by department_name
order by avg_salary desc
limit 1;


-- 5: count employees hired each year:
-- extract year from date type
-- select extract (year from '2025-12-25'::date);


select extract(year from hire_date) as hire_year, count(*) as employees_hire
from employees
group by hire_year;

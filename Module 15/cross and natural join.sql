
CREATE TABLE employees (
  emp_id INT,
  emp_name VARCHAR(50),
  dept_id INT
);


CREATE TABLE departments (
  dept_id INT,
  dept_name VARCHAR(50)
);


-- Inserting sample data
INSERT INTO employees VALUES (1, 'Jhon Doe', 101);
INSERT INTO employees VALUES (2, 'Jane Smith', 102);

INSERT INTO departments VALUES (101, 'Human Resources');
INSERT INTO departments VALUES (102, 'Marketing');


SELECT * from employees;
SELECT * from departments;


-- cross join
select * from employees
cross join departments;


-- natural join
select * from employees
natural join departments;
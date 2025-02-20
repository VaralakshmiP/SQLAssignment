create table employees(
	id SERIAL PRIMARY KEY,
	name TEXT NOT NULL,
	salary NUMERIC(10 2),
	hire_date DATE,
	department_id INT
)

create table departments(
	department_id  SERIAL PRIMARY KEY,
	department_name TEXT NOT NULL,
	budget  NUMERIC(15, 2)
)

create table projects(
	project_id SERIAL PRIMARY KEY,
	project_name TEXT NOT NULL,
	start_date DATE,
	end_date DATE
)

create table employee_projects(
	employee_id INT REFERENCES employees(id),
	project_id INT REFERENCES projects(project_id),
	hours_worked NUMERIC(5,2)
)

-- 1, table created so adding constraint
ALTER TABLE employees ADD CONSTRAINT empl_dept_foreign FOREIGN KEY (department_id) REFERENCES departments(department_id)

-- 2, adding check constraint
ALTER TABLE projects ADD CHECK (end_date >= start_date)

-- 3
ALTER TABLE employees ADD COLUMN email TEXT UNIQUE

-- 4
INSERT into departments (department_name, budget) values('Research & Development', 1000000)
select * from departments

-- 5
INSERT into employees (name, salary, hire_date, department_id) values('John Doe', 75000, '2023-01-15', 1)
select * from employees

-- 6
INSERT into projects (project_name, start_date, end_date) values('Project Alpha', '2023-02-01', '2023-12-31')
select * from projects

-- 7
INSERT into employee_projects (employee_id, project_id, hours_worked) values(1, 1, 120)
select * from employee_projects

-- 8
select * from employees where EXTRACT(YEAR FROM hire_date) = 2023

-- 9
select name from employees where salary > (select AVG(salary) from employees) 

-- 10
select name from employees where department_id = (SELECT department_id from departments where department_name  = 'Research & Development')

-- 11
INSERT into employees (name, salary, hire_date, department_id) values('Valli', 100000, '2024-01-15', 1)
select * from employees
select name from employees where id NOT IN (SELECT employee_id from employee_projects)

-- 12
insert into departments (department_name, budget) values('Human Resources', 500000)
select * from departments
INSERT into employees (name, salary, hire_date, department_id) values('Ram', 125000, '2024-01-15', 2)
select department_name, (select SUM(salary) from employees where employees.department_id = departments.department_id) as total_salary
	from departments

-- 13
INSERT into projects (project_name, start_date, end_date) values('Project Beta', '2024-02-01', '2024-12-31')
INSERT into employee_projects (employee_id, project_id, hours_worked) values(2, 2, 150)
select name  from employees 
	where id IN (select employee_id from employee_projects 
		where project_id IN (select project_id from projects where EXTRACT(YEAR from start_date) = 2023)) 

-- 14
select project_name, 
	(select count(employee_id) from employee_projects where employee_projects.project_id = projects.project_id ) as employee_count 
	from projects

-- 15
UPDATE employees set salary = (employees.salary + (employees.salary/10)) where department_id  = (select department_id from departments where department_name = 'Research & Development')
select * from employees

-- 16
select * from projects
UPDATE projects set end_date = '2024-01-31' 
	where project_id = (select project_id from projects where project_name = 'Project Alpha')
select * from projects

-- 17
select * from employee_projects
UPDATE employee_projects set hours_worked  = 150 
	where project_id = (select project_id from projects where project_name = 'Project Alpha') and
	employee_id = (select id from employees where name = 'John Doe')
select * from employee_projects

-- 18
select id from employees where id NOT IN (select employee_id from employee_projects)
DELETE from employees where id NOT IN (select employee_id from employee_projects)
select id from employees where id NOT IN (select employee_id from employee_projects)

-- 19
select * from projects
select * from employee_projects
DELETE from employee_projects
	where project_id = (SELECT project_id from projects where project_name = 'Project Alpha')
DELETE from projects where project_name = 'Project Alpha'
select * from employee_projects
select * from projects


-- 20
INSERT into projects (project_name) values('Project 1'), ('Project 2'), ('Project 3')
select * from projects
select * from employee_projects
INSERT into employee_projects (employee_id, project_id) values (1, 3), (1, 2)
select * from employee_projects
select * from employees
select name from employees 
	where id  IN (select employee_id from employee_projects GROUP BY employee_id having COUNT(employee_id) > 1)
	
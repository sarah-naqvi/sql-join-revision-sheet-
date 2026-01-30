create database joining ;
use joining;
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    department_id INT,
    salary INT,
    join_date DATE
);
INSERT INTO employees VALUES
(1, 'Aarav', 101, 60000, '2022-01-10'),
(2, 'Neha', 102, 45000, '2021-03-15'),
(3, 'Aditi', 103, 75000, '2020-07-22'),
(4, 'Rahul', 101, 50000, '2023-02-01'),
(5, 'Ankit', 103, 30000, '2022-11-12'),
(6, 'Sneha', 102, 40000, '2019-06-30'),
(7, 'Arjun', 101, 90000, '2018-09-18'),
(8, 'Meera', 104, 35000, '2021-12-05');
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(30)
);
INSERT INTO departments VALUES
(101, 'IT'),
(102, 'HR'),
(103, 'Finance'),
(104, 'Marketing'),
(105, 'Operations');
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    emp_id INT,
    project_name VARCHAR(50)
);
INSERT INTO projects VALUES
(1, 1, 'AI Dashboard'),
(2, 3, 'Budget Analysis'),
(3, 4, 'Website Revamp'),
(4, 7, 'Cloud Migration'),
(5, 1, 'Data Pipeline');

#ques1 : Display employee names along with their department names.
select e.name , d.department_name 
from employees e
join departments d
on e.department_id = d.department_id;

#ques2 : Display employee name and salary with their department name.
select e.name,e.salary, d.department_name
from employees e
join departments d
on e.department_id = d.department_id;

#ques3 : Display employees who work in the IT department.
select e.*, d.department_name 
from employees e
join departments d
on e.department_id = d.department_id 
where department_name = 'IT';

#ques4 : Display employees who joined after 2021 along with department name.
select e.*,d.department_name
from employees e
join departments d
on e.department_id = d.department_id
where join_date > '2021-12-31';

#ques5 : Display department-wise employee count.
select d.department_name , count(*)
from departments d
join employees e
on d.department_id = e.department_id
group by department_name;

#ques6 : Display all employees, including those who do not have any project.
select e.*, p.project_id
from employees e
left join projects p
on e.emp_id = p.emp_id;

#ques7 : Display employee names along with their project names.
select e.name, p.project_name 
from employees e
join projects p
on e.emp_id = p.emp_id;

#ques8 : Display employees who are not assigned to any project.
select e.*,project_name
from employees e
left join projects p
on e.emp_id = p.emp_id
where project_name is null;

#ques9 : Display all departments along with the number of employees in each department.
select d.department_name,count(e.emp_id)as number_of_emp
from departments d
left join employees e
on d.department_id=e.department_id
group by department_name;

#ques10 : Display departments that have no employees.
select d.department_name , count(*) as number_of_emp
from departments d
left join employees e
on d.department_id = e.department_id 
group by department_name
having count(*) is null;

#ques11 : Display employees who earn more than the average salary of their department.
select e.*, d.department_name
from employees e
left join departments d
on e.department_id = d.department_id 
having e.salary > (select avg(salary) from employees);

#ques12 : Display department-wise average salary.
select d.department_name ,avg(salary)
from departments d
left join employees e
on d.department_id = e.department_id 
group by department_name;

#ques13 : Display employees who are working on more than one project
select e.emp_id,e.name, count(p.project_id)
from employees e
join projects p
on e.emp_id = p.emp_id
group by e.emp_id, e.name 
having count(p.project_id) >1;

#ques14 : Display departments where at least one employee earns more than 80,000.
select d.department_name 
from departments d
join employees e
on d.department_id = e.department_id
where salary > 80000
group by department_name 
having max(e.salary)> 80000;


#ques15 : Display employee name, department name, and project name including employees without projects.
   #ques13 : Display employees who are working on more than one project
select e.*, p.count(emp_id)
from employees e
left join projects p
on e.emp_id = p.emp_id
having count(emp_id) >1;

#ques14 : Display departments where at least one employee earns more than 80,000.
select d.department_name ,e.salary, count(*)
from departments d
left join employees e
on d.department_id = e.department_id 
group by department_name 
having count(*) >= 1 and salary > 80000;

#ques15 : Display employee name, department name, and project name including employees without projects.
SELECT e.name, d.department_name, p.project_name
FROM employees e
JOIN departments d
ON e.department_id = d.department_id
LEFT JOIN projects p
ON e.emp_id = p.emp_id;

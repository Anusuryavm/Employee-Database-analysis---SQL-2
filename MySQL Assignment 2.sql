Create database if not exists employee_db;
use employee_db;
Create table if not exists departments (
	department_id int primary key,
    department_name VARCHAR (100));
    
create table if not exists Location (
	location_id int primary key,
    location_name VARCHAR (100));

Create table if not exists Employees (
	employee_id int primary key,
    Employee_name VARCHAR (100),
	gender enum ('M','F'),
	age int,
	hire_date date default (current_date()),
	designation varchar(100),
	salary decimal(10,2),
	department_id int,
	location_id int,
	foreign key(department_id) references departments (department_id),
	foreign key (location_id) references location(location_id)
);

insert into departments (department_id, department_name) values
(01,'Human Resources'),
(02,'Engineering'),
(03,'Finance'),
(04,'Marketing'),
(05,'Sales'),
(06,'Operations'),
(07,'Customer Support'),
(08,'Legal'),
(09,'Research and Development'),
(10,'Information Technology');
SELECT * FROM departments;

insert into Location (location_id, location_name) values
(1, 'Chennai - Velachery'),
(2, 'Chennai - Guindy'),
(3, 'Chennai - T. Nagar'),
(4, 'Chennai - Anna Nagar'),
(5, 'Chennai - OMR'),
(6, 'Coimbatore'),
(7, 'Madurai'),
(8, 'Trichy'),
(9, 'Salem'),
(10, 'Tirunelveli'),
(11, 'Bengaluru - Whitefield'),
(12, 'Bengaluru - Electronic City'),
(13, 'Hyderabad - HITEC City'),
(14, 'Mumbai - Andheri'),
(15, 'Pune - Hinjewadi'),
(16, 'Delhi NCR - Gurugram'),
(17, 'Kochi - Infopark'),
(18, 'Ahmedabad'),
(19, 'Kolkata'),
(20, 'Jaipur'),
(21, 'Singapore'),
(22, 'Dubai'),
(23, 'London'),
(24, 'New York'),
(25, 'Tokyo');
SELECT *FROM Location;

INSERT INTO employees (employee_id, employee_name, gender, age, hire_date, designation, salary, department_id, location_id) VALUES
(101, 'Arun Kumar', 'M', 28, '2022-03-15', 'Software Engineer', 65000.00, 2, 1),
(102, 'Divya Nair', 'F', 26, '2023-01-10', 'HR Executive', 42000.00, 1, 2),
(103, 'Karthik Subramanian', 'M', 34, '2020-07-01', 'Financial Analyst', 78000.00, 3, 3),
(104, 'Priya Ramesh', 'F', 31, '2021-05-18', 'Marketing Manager', 85000.00, 4, 4),
(105, 'Vignesh Selvam', 'M', 29, '2022-09-12', 'Sales Executive', 52000.00, 5, 5),
(106, 'Ananya Krishnan', 'F', 25, '2024-02-01', 'Operations Analyst', 48000.00, 6, 6),
(107, 'Suresh Babu', 'M', 37, '2019-11-20', 'Support Lead', 61000.00, 7, 7),
(108, 'Meera Raghavan', 'F', 33, '2021-08-05', 'Legal Counsel', 95000.00, 8, 8),
(109, 'Pradeep Raj', 'M', 27, '2023-06-14', 'R&D Engineer', 70000.00, 9, 9),
(110, 'Kavitha Sundaram', 'F', 30, '2022-01-25', 'System Administrator', 62000.00, 10, 10),
(111, 'Harish Menon', 'M', 35, '2020-03-09', 'Senior Developer', 92000.00, 2, 11),
(112, 'Nithya Shankar', 'F', 24, '2024-07-15', 'Associate Recruiter', 36000.00, 1, 12),
(113, 'Rameshwaram Iyer', 'M', 41, '2018-04-16', 'Accountant', 58000.00, 3, 13),
(114, 'Pooja Verma', 'F', 29, '2022-11-01', 'Content Strategist', 56000.00, 4, 14),
(115, 'Dinesh Patil', 'M', 32, '2021-02-22', 'Account Manager', 74000.00, 5, 15),
(116, 'Sneha Deshmukh', 'F', 27, '2023-09-04', 'Logistics Coordinator', 47000.00, 6, 16),
(117, 'Manoj Thomas', 'M', 30, '2022-06-20', 'Technical Support Engineer', 51000.00, 7, 17),
(118, 'Lavanya Rao', 'F', 36, '2019-10-10', 'Compliance Officer', 88000.00, 8, 18),
(119, 'Gokulnath V', 'M', 26, '2024-01-08', 'Research Scientist', 76000.00, 9, 19),
(120, 'Swathi Hegde', 'F', 32, '2021-12-06', 'Cloud Engineer', 89000.00, 10, 20),
(121, 'Rohith Shetty', 'M', 38, '2018-09-17', 'Engineering Manager', 125000.00, 2, 21),
(122, 'Aishwarya Pillai', 'F', 28, '2023-03-27', 'HR Business Partner', 72000.00, 1, 22),
(123, 'Siddharth Joshi', 'M', 40, '2017-06-12', 'Finance Director', 140000.00, 3, 23),
(124, 'Revathi Mohan', 'F', 31, '2022-04-11', 'Brand Manager', 82000.00, 4, 24),
(125, 'Vikramaditya K', 'M', 34, '2020-12-01', 'Regional Sales Head', 110000.00, 5, 25);
SELECT *FROM employees;

select distinct salary from employees;

select age as Employee_age, salary as Employee_salary from employees;
SELECT * FROM employees;

select * from employees 
	WHERE salary>50000 and 
	hire_date <'2016-01-01';
    
select *from employees
	where designation is null;
    
update employees set designation='Data Scientist'
    where employee_id=104;
    
select department_id from departments
	order by department_id asc;
    
select salary from employees
	order by salary desc;

select sum(salary) from employees;
select min(age) from employees;

select location_id, max(salary) from employees
	group by location_id;
    
select avg(salary) from employees
	where designation='analyst';
    
select Employee_name from employees
	order by hire_date='2018-01-01'
    limit 5;
    
select department_id, count(*) as employee_count from employees
    group by department_id
    having count(*) <3;
    
select location_id,avg(age) as avg_age from employees
	where gender='F'
    group by location_id having avg(age)<30;
    
/*JOINS*/

select 
	e.employee_name,
    e.designation,
    d.department_name from employees as
    e inner join departments as d 
    on e.department_id=d.department_id;
    
select
	d.department_name,
    count(e.employee_id) as total_employees
from departments as d
left join employees e 
on d.department_id=e.department_id
group by 
	d.department_id,
	d.department_name
order by
	total_employees desc;
    
select 
	l.location_name,
    e.employee_name from employees as e
    right join location as l
    on e.location_id=l.location_id; 

select
	d.department_name,
    l.location_name from departments as d
    cross join location as l;
    
/*WINDOW FUNCTION*/

select
	employee_id,
    employee_name,
    department_id,
    salary,
    RANK () over (order by salary desc) as salary_rank from employees;
    
select
	employee_id,
    employee_name,
    department_id,
    salary,
    DENSE_RANK() over ( 
		partition by department_id
        order by salary desc
	) as dept_dense_rank from employees;
	
select
	employee_id,
    employee_name,
    department_id,
    salary,
    SUM(SALARY) over (
		partition by department_id
        order by salary desc
	) as running_total_salary from employees; 
    

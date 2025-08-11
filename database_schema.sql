show schemas;
create schema psna;
drop schema if exists psna;
use psna;
create table Student_details(
	Student_name varchar(50) not null,
    Student_reg_no int(10) not null,
    Student_email varchar(70) not null,
    Student_dept char(10) not null,
	Student_dob date not null,
    Student_phone_number int(10) not null
);
show tables;
select * from student_details;
desc student_details;










create schema TCS;
show schemas;
use TCS;
create table employee_detail(
name_ char(50) ,
id int ,
email varchar(70) not null,
date_of_join date ,
ph_no bigint not null,
city char(50) not null,
country char(40) not null,
emp_role varchar(50),
team varchar(40)
);
show tables;
-- drop table if exists employee_detail;
select * from employee_detail;
desc employee_detail;

insert into employee_detail values('avishkar',14,'avi@gmail.com','2011-10-11',1234567899,'madurai','india','developer','eee');
select * from employee_detail where id=39;

create table star_emp as
	select
    name_,
    id,
    email,
    emp_role
    from employee_detail;
    
    show tables;
    select * from star_emp;
    
    create temporary table stars (
		name_ char(50),
        salary int(50),
        age int(2)
        );
        show tables;
        insert into stars value('ram',2000,45),('hari',3000,56),('siva',9000,22),('barath',6000,20);
        select * from stars where name_='ram';
        select * from stars;
        select salary,age from stars where salary>=3000 and age>20;
        select * from stars where age>22 limit 3;
        drop table stars;
        














create schema icci;
use icci;
create table ipl(
player_name char(40),
skill char(40),
strikerate decimal(5,2),
team char(40),
salary int(50),
age int(3),
rank_ int(2)
);
-- drop table if exists ipl;
-- show tables;
insert into ipl values
	('dhoni','wicket keeper',122.22,'csk',20000,55,1),
    ('rohit','bowler',111.45,'mi',10000,45,2),
    ('virat','bowler',432.22,'rcb',40000,55,2),
    ('gowthem','wicket keeper',222.45,'mi',30000,34,3),
    ('abi','batsman',222.43,'rcb',40000,33,3),
    ('sunil','bowler',444.34,'rcb',50000,33,2);
    
select * from ipl;
select concat('the best palyer name is ',player_name) from ipl
where strikerate>150.9
order by player_name asc
limit 2;

    select player_name,skill,salary from ipl where rank_ <2 ;














create schema shop;
use shop;
-- drop table shop_details;
create table shop_details(
	product_id int(100) primary key,
	product_name varchar(30) not null,
    quantity int(10) not null,
    product_type varchar(20) not null,
    price int(20) not null,
    phone_number bigint not null
);
show tables;
insert into shop_details values
(1,'rice',2,'rice',300,111111),
(2,'wheat',1,'food',200,1010110),
(3,'milk',1,'drink',50,202220),
(4,'mango',3,'fruit',150,3030303),
(5,'cookies',5,'snacks',300,404040404),
(6,'chips',6,'snacks',200,5050050),
(7,'onion',3,'vegetables',250,6060606);
select * from shop_details;
select product_name,product_id from shop_details where product_name like 'c%';
select product_name from shop_details where product_name like '%o';
select quantity from shop_details where quantity > 2;

create table demo_shop_details as
select
product_id,
product_name,
quantity
from shop_details;

select product_name from shop_details where product_name like '__n%';
select product_name from shop_details where product_name like '___p%';
















CREATE SCHEMA assignment1;
use assignment1;
show tables;
CREATE TABLE projects (
    project_id INT AUTO_INCREMENT PRIMARY KEY,
    project_name VARCHAR(100),
    client_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget DECIMAL(10,2)
);
INSERT INTO projects (project_name, client_name, start_date, end_date, status, budget)
VALUES 
('E-Commerce Website', 'Amazon', '2022-01-10', '2025-06-15', 'Completed', 1200000.00),
('Mobile App', 'Google', '2023-03-01', NULL, 'In Progress', 950000.00),
('AI Chatbot', 'OpenAI', '2021-09-20', '2022-05-30', 'Completed', 800000.00),
('CRM System', 'Salesforce', '2024-01-10', NULL, 'In Progress', 1500000.00),
('Inventory Tracker', 'Walmart', '2020-05-05', '2021-07-18', 'On Hold', 600000.00);

select * from projects ;

select concat('the best project is ',project_name) from projects
where end_date is not null
order by datediff(end_date,start_date) asc
limit 1;

select sum(budget) as sum_budget from projects;

select client_name ,avg(budget) as avg_budget from projects 
group by client_name
having avg(budget)>50000
order by avg_budget desc;

SELECT * FROM projects
ORDER BY budget DESC;

SELECT * FROM projects WHERE status = 'In Progress';
SELECT * FROM projects WHERE YEAR(end_date) > 2000;

SELECT SUM(budget) AS total_completed_budget
FROM projects
WHERE status = 'Completed';

SELECT client_name, COUNT(*) AS project_count
FROM projects
GROUP BY client_name;


SELECT project_id, project_name, 
       DATEDIFF(end_date, start_date) AS duration_days
FROM projects
WHERE end_date IS NOT NULL;

SELECT status, 
       AVG(budget) AS average_budget
FROM projects
GROUP BY status;

SELECT project_id, project_name, 
       DATEDIFF(end_date, start_date) AS duration_days
FROM projects
WHERE end_date IS NOT NULL
ORDER BY duration_days asc
LIMIT 1;

SELECT * FROM projects WHERE YEAR(end_date) = YEAR(CURDATE());

CREATE VIEW high_budget_projects AS SELECT * FROM projects
WHERE budget > 1000000;

SELECT client_name, 
       COUNT(*) AS number_of_projects, 
       SUM(budget) AS total_budget
FROM projects
GROUP BY client_name;


















create schema customers;
use customers;
create table customer(
c_id int primary key,
c_name varchar(50) not null,
product_name varchar(50) not null,
city char(50) not null
);

-- drop table order_;

select * from customer;
insert into customer values
(1,'sri','samsung','mdu'),(2,'ram','iphone','cbu'),(3,'sam','redmi','mdu'),(4,'jack','iphone','chennai');

create table order_(
c_id int,
product_name varchar(50),
o_date date,
d_date date,
amount int(100)
);

insert into order_ values
(1,'samsung','2020-09-09','2020-11-17',20000),(2,'iphone','2020-12-14','2020-12-20',40000),
(3,'redmi','2022-04-11','2022-05-11',50000),
(4,'iphone','2025-01-10','2025-01-10',50000);
	
select * from order_;

select c_name,product_name from customer 
where product_name = (select product_name from customer 
where c_name='jack');

select c_name from customer 
where c_id in (select c_id from order_ 
where d_date > '2000-01-01');

select c_name from customer 
where c_id in (select c_id from order_ 
where amount = (select max(amount) from order_));

select c_name from customer
where c_id in (select c_id from order_
where d_date between '2019-12-31' and '2025-12-31'); 


use customers;
alter table customer add column order_id int not null;

select * from customer;
alter table customer add column description_prod varchar(100);

alter table customer drop column order_id ;

alter table customer modify description_prod int(10);
alter table customer drop column description_prod;

alter table customer 
modify order_id int(10);

alter table customer 
rename column order_id to o_id;

alter table customer 
change o_id order_id int(10);

rename table customer to customer_details;
select * from customer_details;

rename table customer_details to customer;
select * from customer;

update customer set product_name = '15 pro' where c_name='jack';

select customer,order_
from customer c
join order_ o on c.c_id=o.c_id;

















create schema employee;
use employee;
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    department_id INT,
    salary DECIMAL(10, 2),
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

INSERT INTO departments (department_id, department_name) VALUES
(1, 'HR'),
(2, 'Engineering'),
(3, 'Marketing'),
(4, 'Finance');

INSERT INTO employees (employee_id, employee_name, department_id, salary) VALUES
(101, 'Alice', 1, 50000.00),
(102, 'Bob', 2, 60000.00),
(103, 'Charlie', 2, 70000.00),
(104, 'David', 3, 55000.00),
(105, 'Eve', NULL, 40000.00);


SELECT e.employee_name, d.department_name
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id;

SELECT d.department_name, e.employee_name
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id;

SELECT employee_name
FROM employees
WHERE department_id IS NULL;

SELECT d.department_name, SUM(e.salary) AS total_salary
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id
GROUP BY d.department_name;

SELECT e.employee_name
FROM employees e
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM employees e2
    WHERE e2.department_id = e.department_id
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT,
    employee_id INT,
    assigned_date DATE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
    -- Assuming employees table already exists
    -- FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

SELECT p.project_name
FROM projects p
WHERE p.project_id IN (
    SELECT pa.project_id
    FROM project_assignments pa
    GROUP BY pa.project_id
    HAVING COUNT(pa.employee_id) > 3
);

SELECT project_name
FROM projects
WHERE DATEDIFF(end_date, start_date) = (
    SELECT MAX(DATEDIFF(end_date, start_date)) FROM projects
);

INSERT INTO projects (project_id, project_name, start_date, end_date) VALUES
(201, 'Website Redesign', '2024-01-01', '2024-03-01'),
(202, 'Mobile App', '2024-02-15', '2024-06-01'),
(203, 'Marketing Campaign', '2024-03-10', '2024-03-25'),
(204, 'Cloud Migration', '2023-12-01', '2024-07-01'),
(205, 'AI Research', '2024-04-01', '2024-12-31');

INSERT INTO project_assignments (assignment_id, project_id, employee_id, assigned_date) VALUES
(301, 201, 101, '2024-01-05'),
(302, 201, 102, '2024-01-06'),
(303, 202, 102, '2024-02-20'),
(304, 202, 103, '2024-02-21'),
(305, 202, 104, '2024-02-22'),
(306, 202, 101, '2024-02-23'),
(307, 204, 103, '2024-03-01');


select * from projects;

SELECT employee_id
FROM employees
WHERE employee_id NOT IN (
    SELECT employee_id FROM project_assignments
);

SELECT project_name
FROM projects
WHERE start_date > (
    SELECT AVG(start_date) FROM projects
);

SELECT project_name
FROM projects
WHERE project_id NOT IN (
    SELECT DISTINCT project_id FROM project_assignments
);



















create schema session1;
use session1;
create table employee(
e_name varchar(50) not null,
e_id int not null,
salary int
);

insert into employee values
("arun",101,20000),
("barath",102,30000);
insert into employee values
("avi",101,20000),
("arul",102,30000);
select * from employee;

create table manager(
	m_name varchar(100) not null,
    m_id int not null,
    salary int );
    
insert into manager values
('karthick',103,30000),
('siva',104,40000),
('ram',105,50000);

select * from manager;
alter table manager modify m_id int primary key;
desc manager;



















create schema session2;
use session2;
create table employee2(
	e_name varchar(100) not null,
    e_id int primary key,
    e_salary int not null,
    e_dept varchar(50)
    );
    
insert into employee2 values
('vijay',101,10000,'developer'),
('ajay',102,20000,'HR'),
('jai',103,30000,'tester'),
('ram',104,40000,'developer'),
('sam',105,50000,'developer');

select * from employee2;

create table manager2(
m_name varchar(50) not null,
m_id int not null,
m_salary int not null
);
select * from manager2;
insert into manager2 values
('mani',110,10000),
('siva',111,20000),
('ram',112,300000),
('sam',113,400000);










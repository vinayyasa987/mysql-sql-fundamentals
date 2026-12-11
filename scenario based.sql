use companydb;
show tables;
select * from employee;
select dept,max(sal) as maximum_salary from employee where gender='female' or age>30 group by dept having max(sal)>65000 order by max(sal) desc limit 3 offset 1;
select job,count(*),avg(sal) from employee where city in('bangalore','chennai','hyderabad') group by job having avg(sal) between 40000 and 70000  order by avg(sal);
select city,count(*) as employee_count,sum(sal) as total_salary from employee where (age between 25 and 35) and dept not in('sales') group by city having total_salary >100000 order by total_salary desc;
select dept,gender,avg(sal) as average_sal,count(*) as employee_count from employee where ename like ('A%') or ename like ('r%') or ename like ('s%') group by dept,gender having average_sal>45000 order by  average_sal desc limit 4 offset 2;
show databases;

use comapnydb;
show tables;



  CREATE TABLE updated_employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    salary DECIMAL(10,2),
    joining_date DATE,
    birth_date DATE
);


INSERT INTO updated_employees
(emp_name, department, salary, joining_date, birth_date)
VALUES
('Ravi', 'IT', 55000, '2022-01-15', '1998-05-20'),
('Priya', 'HR', 48000, '2021-06-10', '1997-08-15'),
('Arun', 'IT', 72000, '2020-03-25', '1995-12-10'),
('Sneha', 'Finance', 65000, '2023-02-18', '1999-01-25'),
('Kiran', 'HR', 52000, '2022-11-05', '1996-07-12'),
('Anil', 'IT', 60000, '2024-01-20', '2000-03-30'),
('Divya', 'Finance', 75000, '2019-09-12', '1994-11-18'),
('Manoj', 'Sales', 45000, '2023-07-01', '1998-02-14'),
('Pooja', 'Sales', 58000, '2021-12-20', '1997-06-22'),
('Suresh', 'IT', 68000, '2020-08-30', '1995-10-05');
 select * from updated_employees;
 select now() ;
 select curtime() ;
 select emp_name, year(joining_date) from updated_employees;
 select emp_name, monthname(joining_date) from updated_employees;
 select emp_name, day(joining_date) from updated_employees;
 select emp_name, dayofweek(joining_date) from updated_employees;
 select emp_name from updated_employees where datediff(curdate(),joining_date)>1000;
 select emp_name,joining_date,date_add(joining_date,interval 1 year) from updated_employees;
select emp_name,date_add(joining_date,interval 30 day) from updated_employees;
select emp_name,date_sub(joining_date,interval 6 month) from updated_employees;
select * from updated_employees where joining_date>= date_sub(curdate(), interval 3 year);
SELECT emp_name, DATE_FORMAT(joining_date, '%d-%m-%Y') AS joining_date
FROM updated_employees;
SELECT emp_name, DATE_FORMAT(joining_date, '%d-%M-%Y') AS joining_date
FROM updated_employees;
select str_to_date('25-08-2024','%d-%m-%Y');
select str_to_date('15-january-2023','%d-%M-%Y');
INSERT INTO updated_employees (emp_name, department, salary, joining_date, birth_date)
VALUES ('Vikram',  'IT', 50000, '2026-12-07','1996-04-01');
show databases;
use companydb;
show tables;
CREATE TABLE employees (
    emp_id INT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10,2),
    bonus DECIMAL(10,2),
    commission DECIMAL(10,2)
);
INSERT INTO employees
(emp_id, first_name, last_name, department, salary, bonus, commission)
VALUES
(101, 'John', 'Smith', 'IT', 48500.00, 2500.00, 1200.00),
(102, 'Sarah', 'Johnson', 'HR', 52750.00, 3000.00, 800.00),
(103, 'Michael', 'Brown', 'Sales', 61250.00, 4500.00, 3500.00),
(104, 'David', 'Wilson', 'IT', 73499.00, 5000.00, 2100.00),
(105, 'Emma', 'Davis', 'Finance', 45680.00, 2200.00, 1500.00),
(106, 'Robert', 'Miller', 'Sales', 58990.00, 3500.00, 4200.00),
(107, 'Olivia', 'Taylor', 'HR', 51025.00, 2800.00, 900.00),
(108, 'Daniel', 'Anderson', 'IT', 67555.00, 4200.00, 1800.00),
(109, 'Sophia', 'Thomas', 'Finance', 49875.00, 2500.00, 1300.00),
(110, 'James', 'Jackson', 'Sales', 80500.00, 6000.00, 5500.00),
(111, 'Emily', 'White', 'IT', 92549.00, 7500.00, 3200.00),
(112, 'William', 'Harris', 'Finance', 55999.00, 3100.00, 1700.00),
(113, 'Ava', 'Martin', 'HR', 47250.00, 2400.00, 700.00),
(114, 'Christopher', 'Thompson', 'Sales', 68765.00, 4000.00, 3900.00),
(115, 'Isabella', 'Garcia', 'IT', 75999.00, 5200.00, 2500.00);
select * from employees;
select  round(salary,-3) from employees ;
select first_name ,round(salary,2) as round_salary from employees;
select salary,ceil(salary) as next_whole_number from employees;
select salary,floor(salary) as before_whole_number from employees;
select salary, power(salary,2) as salary_squared from employees;
select salary, sqrt(salary) as salary_square_rooted from employees;
select salary,abs(salary-60000) as absolute_diffrence from employees;
select mod(salary,1000) as reminder from employees;
select first_name,rand() as random_value from employees;
select salary,sign(salary) as sign_salary from employees;
select first_name,bonus,salary,commission,greatest(salary,bonus,commission)from employees;
select first_name,bonus,salary,commission,least(salary,bonus,commission)from employees;
select first_name,upper(first_name) from employees;
select first_name,lower(first_name) from employees;
select length(first_name) from employees;
select first_name,char_length(concat(first_name,' ', last_name)) from employees;
select first_name,left(first_name,3) as 3_characteres from employees;
select last_name,right(last_name,3) as 3_characteres from employees;
select first_name,left(first_name,4) as 4_characteres from employees;
select concat(first_name,' ', last_name) as full_name from employees;
select concat(first_name,'-',last_name,'-',department) as full_name_with_department from employees;
select replace(first_name,'a','@') from employees;
select trim(first_name) from employees;
select lpad(first_name,10,'*') from employees;
select rpad(first_name,10,'*') from employees;
select first_name,locate('a',first_name) from employees;
select first_name from employees where first_name like '%an%' ;
select last_name,locate('son',last_name) from employees;
select first_name,char_length(first_name) from employees where char_length(first_name)>5;
select concat(first_name,' ',last_name) as full_name,length(concat(first_name,' ',last_name)) as name_length, locate('a',concat(first_name,' ',last_name)) as name_position from employees;
CREATE TABLE emmployees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    salary DECIMAL(10,2),
    bonus DECIMAL(10,2),
    commission DECIMAL(10,2),
    phone VARCHAR(15)
);
INSERT INTO emmployees
(emp_id, emp_name, department, salary, bonus, commission, phone)
VALUES
(101, 'Rahul', 'IT', 55000, 5000, NULL, '9876543210'),
(102, 'Priya', 'HR', 45000, NULL, 3000, NULL),
(103, 'Arun', 'Finance', 60000, 7000, NULL, '9876501234'),
(104, 'Sneha', 'IT', 52000, NULL, 2500, '9123456780'),
(105, 'Kiran', NULL, 48000, 4000, NULL, NULL),
(106, 'Anjali', 'Sales', 65000, NULL, 5000, '9988776655'),
(107, 'Vijay', 'HR', 42000, 3000, NULL, NULL),
(108, 'Meena', NULL, 58000, NULL, 3500, '9090909090'),
(109, 'Ravi', 'Finance', 62000, 6000, NULL, NULL),
(110, 'Divya', 'Sales', 70000, NULL, 6000, '8888888888');
select emp_name,department,ifnull(department,'Not assigned') as replaced from emmployees;
select emp_name,bonus,ifnull(bonus,'0') as replaced from emmployees;
select phone from emmployees where phone is null;
select emp_name,commission,ifnull(commission,'0') from emmployees; 
select emp_name,salary,bonus, salary+ifnull(bonus,0) as total_amount from emmployees;
select emp_name,coalesce(commission,bonus,0) as available_amount from emmployees;
select emp_name from emmployees where department is null ;
select emp_name,phone,ifnull(phone,'no phone') as phone_update from emmployees;
select emp_name,salary,nullif(salary,'60000') as updated_salary from emmployees;
select emp_name,nullif(bonus,'5000') as updated_bonus from emmployees;
CREATE TABLE Students_A (
    student_id INT,
    student_name VARCHAR(30),
    course VARCHAR(30)
);
INSERT INTO Students_A VALUES
(1, 'Ravi', 'Java'),
(2, 'Priya', 'SQL'),
(3, 'Arun', 'Python'),
(4, 'Sneha', 'Java'),
(5, 'Kiran', 'Testing'),
(6, 'Divya', 'SQL');

CREATE TABLE Students_B (
    student_id INT,
    student_name VARCHAR(30),
    course VARCHAR(30)
);
INSERT INTO Students_B VALUES
(3, 'Arun', 'Python'),
(4, 'Sneha', 'Java'),
(5, 'Kiran', 'Testing'),
(7, 'Manoj', 'Python'),
(8, 'Anu', 'Java'),
(9, 'Rahul', 'SQL');

CREATE TABLE Students_C (
    student_id INT,
    student_name VARCHAR(30),
    course VARCHAR(30)
);
INSERT INTO Students_C VALUES
(1, 'Ravi', 'Java'),
(3, 'Arun', 'Python'),
(7, 'Manoj', 'Python'),
(10, 'Pooja', 'Testing'),
(11, 'Ramesh', 'SQL'),
(12, 'Swathi', 'Java');
select * from students_A union select * from students_B;
select * from students_A union all  select * from students_B;
select * from students_A intersect select * from students_B;
select * from students_A except select * from students_B;
select * from students_B except select * from students_A;
select * from students_A union select * from students_B union select * from students_C;
select * from students_A intersect select * from students_B intersect select * from students_C;
select * from students_A intersect select * from students_C except select * from students_B;
select * from students_B union all  select * from students_C;
(select * from students_A union select * from students_B union select * from students_C) except (select * from students_A intersect select * from students_B intersect select * from students_C);
create database joins;
use joins;
CREATE TABLE department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50),
    location VARCHAR(50)
);

INSERT INTO department VALUES
(10,'HR','Hyderabad'),
(20,'IT','Bangalore'),
(30,'Finance','Chennai'),
(40,'Sales','Mumbai'),
(50,'Marketing','Pune'),
(60,'Support','Delhi'),
(70,'Testing','Kolkata');

CREATE TABLE employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary DECIMAL(10,2),
    gender VARCHAR(10),
    dept_id INT,
    manager_id INT
);

INSERT INTO employee VALUES
(101,'Rahul',50000,'Male',20,105),
(102,'Sneha',45000,'Female',10,105),
(103,'Kiran',60000,'Male',20,105),
(104,'Anjali',55000,'Female',30,106),
(105,'Amit',90000,'Male',20,NULL),
(106,'Priya',85000,'Female',40,NULL),
(107,'Ravi',40000,'Male',50,106),
(108,'Meena',70000,'Female',NULL,105),
(109,'Suresh',48000,'Male',80,106),
(110,'Divya',62000,'Female',20,105),
(111,'Vikas',38000,'Male',60,106),
(112,'Pooja',46000,'Female',10,105);
select e.emp_name,d.dept_name from employee e inner join department d on e.dept_id=d.dept_id; 















 















































 
 
 
 
 
 






 








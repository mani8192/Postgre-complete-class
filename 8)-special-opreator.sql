-- SPAICEL OPREATOR IN SQL 


CREATE TABLE employee_data (
    emp_id INT,
    name VARCHAR(100),
    age INT,
    department VARCHAR(50),
    salary INT,
    experience INT
);


INSERT INTO employee_data (emp_id, name, age, department, salary, experience) VALUES
(1, 'Manish', 21, 'IT', 25000, 1),
(2, 'Harsh', 25, 'HR', 30000, 3),
(3, 'Aman', 28, 'IT', 45000, 5),
(4, 'Neha', 24, 'Finance', 32000, 2),
(5, 'Rohit', 30, 'IT', 60000, 7),
(6, 'Anjali', 27, 'HR', 40000, 4),
(7, 'Kunal', 23, 'Marketing', 28000, 1),
(8, 'Pooja', 29, 'Finance', 55000, 6);

select * from employee_data;



-- BETWEEN opreator--
select * from employee_data
where salary between 30000 and 50000;


-- LIKE OPRETOR --
select * from employee_data 
where name like '%a'


-- IN opreator --
select * from employee_data
where department in ('IT' , 'HR')



-- basic qustions--

-- Q1.List employees whose age is between 22 and 30.

select * from employee_data where 
age between 22 and 30;


-- Q2. List employees whose salary is between 30,000 and 50,000.

select * from employee_data
where salary between 30000 and 50000;


-- Q3.List employees whose experience is between 2 and 5 years.

select * from employee_data
where experience between 2 and 5;


-- Q4. List employees whose name starts with 'A'.
select * from employee_data
where name like 'A%'


-- Q5.List employees whose name ends with 'h'.
select * from employee_data 
where name like '%h';

-- Q6. List employees whose name contains 'an'.
select * from employee_data 
where name like '%an'


-- Q7.List employees who work in the IT, HR, or Finance department.
select * from employee_data 
where department in ('IT',  'HR' ,'Finance'  );


-- Q8. List employees whose experience is 1, 3, or 5 years.
select * from employee_data 
where experience in (1,3,5);




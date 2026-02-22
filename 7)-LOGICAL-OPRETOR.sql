-- LOGICAL OPREATOR --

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


-- AND-- both condition is true
select * from employee_data
where salary >= 30000 and age >= 25;



-- OR -- one condition is true 
select * from employee_data 
where department = 'IT' or experience >= 2;


-- NOT-- 

select *  from employee_data
where not (department = 'IT');



-- Q1.List employees who are in the IT department AND have a salary greater than 30,000.

select * from employee_data
where department = 'IT' and salary >= 30000;


-- Q2.List employees whose age is greater than 25 AND experience is 3 years or more.
select * from employee_data where age > 25 and experience >= 3;

-- Q3.List employees who are in the HR department OR the Finance department.
select * from employee_data 
where department = 'HR' or department = 'finance';


-- Q4.List employees whose salary is less than 30,000 OR experience is equal to 1 year.
select * from employee_data 
where salary < 30000 and experience = 1;



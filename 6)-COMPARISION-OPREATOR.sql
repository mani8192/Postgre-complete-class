-- COMPARISION OPREATOR --
CREATE TABLE employee_data (
    id SERIAL,
    name VARCHAR(100),
    department VARCHAR(50),
    salary INT,
    experience INT
);


-- INSERT DATA
INSERT INTO employee_data (name, department, salary, experience) VALUES
('Amit','IT',45000,2),
('Rahul','HR',30000,1),
('Neha','Finance',60000,5),
('Priya','IT',55000,4),
('Rohit','Sales',28000,1),
('Ankit','IT',70000,6),
('Pooja','HR',35000,2),
('Suman','Finance',50000,3),
('Vikas','Sales',32000,2),
('Kiran','IT',48000,3),

('Manoj','HR',36000,2),
('Ritu','Finance',62000,6),
('Sandeep','IT',51000,4),
('Nisha','Sales',29000,1),
('Alok','IT',68000,7),
('Kavita','HR',34000,2),
('Deepak','Finance',54000,4),
('Sunita','Sales',31000,2),
('Gaurav','IT',59000,5),
('Meena','HR',33000,1),

('Pankaj','Finance',57000,5),
('Anjali','IT',61000,6),
('Harish','Sales',35000,3),
('Divya','HR',38000,3),
('Saurabh','IT',72000,8),
('Payal','Finance',49000,3),
('Rakesh','Sales',36000,3),
('Isha','HR',37000,2),
('Nitin','IT',65000,6),
('Preeti','Finance',52000,4),

('Mahesh','Sales',34000,2),
('Swati','HR',39000,3),
('Kunal','IT',58000,5),
('Rekha','Finance',61000,6),
('Sahil','Sales',33000,2),
('Jyoti','IT',56000,4),
('Farhan','HR',35500,2),
('Pallavi','Finance',54500,4),
('Dinesh','Sales',37000,3),
('Neelam','IT',60000,5);


SELECT * from employee_data;

-- Comparison Operator Questions

-- 1️⃣ Display all employees whose salary is greater than 50,000.
select * from employee_data where salary > 50000;
-- 2️⃣ Show employees whose salary is less than 30,000.
select * from employee_data where salary < 30000;

-- 3️⃣ List employees whose experience is equal to 3 years.
select * from employee_data where experience = 3;

-- 4️⃣ Display employees whose experience is not equal to 2 years.
select * from employee_data where experience != 2;

-- 5️⃣ Show all employees whose salary is greater than or equal to 40,000.
select * from employee_data where salary >= 35000;

-- 6️⃣ List employees whose salary is less than or equal to 35,000.
select * from employee_data where salary <= 35000;

-- 7️⃣ Display employees who belong to the IT department.
select * from employee_data where department = 'IT';

-- 8️⃣ Show employees who do not belong to the HR department.
select * from employee_data where department != 'HR';

-- 9️⃣ Display employees whose experience is greater than 5 years.
select * from employee_data where experience > 5;

-- 🔟 List employees whose salary is exactly 60,000
select * from employee_data where salary = 60000

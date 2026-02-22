-- OPREATOR

-- create employees table 
CREATE TABLE employee_data(
id serial,
name varchar(100) not null,
last_name varchar(100) not null,
email text,
department varchar(100),
salary decimal(8,2),
joing_date date  default current_date
);


-- insert date in this table 

INSERT INTO employee_data (name, last_name, email, department, salary) VALUES
('Amit','Sharma','amit.sharma@gmail.com','IT',45000),
('Rahul','Verma','rahul.verma@gmail.com','HR',38000),
('Neha','Singh','neha.singh@gmail.com','Finance',52000),
('Priya','Gupta','priya.gupta@gmail.com','Marketing',41000),
('Ankit','Mehta','ankit.mehta@gmail.com','IT',60000),
('Pooja','Kumar','pooja.kumar@gmail.com','HR',36000),
('Rohit','Yadav','rohit.yadav@gmail.com','Sales',39000),
('Kiran','Patel','kiran.patel@gmail.com','Finance',55000),
('Suman','Das','suman.das@gmail.com','IT',48000),
('Vikas','Mishra','vikas.mishra@gmail.com','Marketing',42000),

('Arjun','Nair','arjun.nair@gmail.com','IT',62000),
('Sneha','Iyer','sneha.iyer@gmail.com','HR',37000),
('Deepak','Chauhan','deepak.chauhan@gmail.com','Sales',40000),
('Ritu','Malhotra','ritu.malhotra@gmail.com','Finance',51000),
('Manoj','Pandey','manoj.pandey@gmail.com','IT',58000),
('Kavita','Joshi','kavita.joshi@gmail.com','Marketing',43000),
('Sandeep','Rawat','sandeep.rawat@gmail.com','Sales',39500),
('Ayesha','Khan','ayesha.khan@gmail.com','HR',36500),
('Nitin','Agarwal','nitin.agarwal@gmail.com','Finance',54000),
('Divya','Bansal','divya.bansal@gmail.com','IT',61000),

('Rakesh','Thakur','rakesh.thakur@gmail.com','IT',47000),
('Meena','Rani','meena.rani@gmail.com','HR',35000),
('Pankaj','Saxena','pankaj.saxena@gmail.com','Finance',56000),
('Sunita','Arora','sunita.arora@gmail.com','Marketing',44000),
('Gaurav','Kapoor','gaurav.kapoor@gmail.com','Sales',40500),
('Anjali','Chopra','anjali.chopra@gmail.com','IT',59000),
('Mohit','Bhardwaj','mohit.b@gmail.com','HR',37500),
('Preeti','Jain','preeti.jain@gmail.com','Finance',53000),
('Harish','Negi','harish.negi@gmail.com','Sales',41000),
('Nisha','Kulkarni','nisha.k@gmail.com','Marketing',43500),

('Saurabh','Tiwari','saurabh.t@gmail.com','IT',65000),
('Payal','Shukla','payal.shukla@gmail.com','HR',36000),
('Alok','Srivastava','alok.s@gmail.com','Finance',57000),
('Rina','Paul','rina.paul@gmail.com','Marketing',44500),
('Ashish','Goyal','ashish.goyal@gmail.com','Sales',42000),
('Tanvi','Deshmukh','tanvi.d@gmail.com','IT',60000),
('Vinod','Malik','vinod.m@gmail.com','HR',38000),
('Kriti','Soni','kriti.s@gmail.com','Finance',54500),
('Prakash','Lohar','prakash.l@gmail.com','Sales',41500),
('Isha','Mathur','isha.m@gmail.com','Marketing',45000),

('Naveen','Reddy','naveen.r@gmail.com','IT',63000),
('Swati','Bhatt','swati.b@gmail.com','HR',37000),
('Kunal','Bose','kunal.b@gmail.com','Finance',56000),
('Rekha','Menon','rekha.m@gmail.com','Marketing',46000),
('Sahil','Qureshi','sahil.q@gmail.com','Sales',42500),
('Jyoti','Sengar','jyoti.s@gmail.com','IT',59000),
('Farhan','Ali','farhan.a@gmail.com','HR',36500),
('Pallavi','Naik','pallavi.n@gmail.com','Finance',55000),
('Dinesh','Solanki','dinesh.s@gmail.com','Sales',43000),
('Rashmi','Kale','rashmi.k@gmail.com','Marketing',45500),

('Karthik','Rao','karthik.r@gmail.com','IT',64000),
('Simran','Kaur','simran.k@gmail.com','HR',37500),
('Umesh','Purohit','umesh.p@gmail.com','Finance',56500),
('Aarti','Chandel','aarti.c@gmail.com','Marketing',47000),
('Sameer','Farooqui','sameer.f@gmail.com','Sales',43500),
('Bhavna','Tripathi','bhavna.t@gmail.com','IT',61000),
('Irfan','Sheikh','irfan.s@gmail.com','HR',38000),
('Komal','Rathi','komal.r@gmail.com','Finance',55500),
('Mahesh','Pillai','mahesh.p@gmail.com','Sales',44000),
('Neelam','Sethi','neelam.s@gmail.com','Marketing',48000);


select * from employee_data;


-- Arithmetic opretor   Qustion solving
select name , salary, (salary * 0.10) as bonus from employee_data


-- calculate the annual salary and salary increment by 5% show the monthly new salary as well --
select name , salary ,
	(salary * 12) as anunual_salary ,
	(salary * 0.05) as increment_salary,
	(salary + salary*0.05) as new_salary
	from employee_data



select * from employee_data;


-- 1️⃣ Display the updated salary of each employee after adding 5,000 to the current salary.
select * , (salary + 5000) as new_salary from employee_data;

 -- 2️⃣ Calculate the annual salary of each employee(monthly salary × 12)
select * , (salary * 12) as annual_salary from employee_data;

-- 3️⃣ Display the remaining salary after deducting 2,000 from each employee’s salary.
select * , (salary - 2000) as after_deducting from employee_data;

-- 4️⃣ Calculate the 10% bonus for each employee based on their salary.
select * , salary * 0.10 as adding_bonus from employee_data;





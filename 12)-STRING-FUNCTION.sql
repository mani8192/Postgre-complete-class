-- STRING FUNCTION IN SQL --

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    department VARCHAR(50),
    designation VARCHAR(50),
    city VARCHAR(50),
    company VARCHAR(50)
);


INSERT INTO employees VALUES
(1,'Amit','Sharma','amit.sharma@techsoft.com','IT','Developer','Delhi','TechSoft'),
(2,'Rohit','Verma','rohit.verma@techsoft.com','IT','Tester','Noida','TechSoft'),
(3,'Anjali','Gupta','anjali.gupta@infotech.com','HR','HR Executive','Delhi','InfoTech'),
(4,'Pooja','Mehta','pooja.mehta@bizcorp.com','Finance','Accountant','Mumbai','BizCorp'),
(5,'Rahul','Singh','rahul.singh@techsoft.com','IT','Developer','Pune','TechSoft'),
(6,'Neha','Kumari','neha.kumari@infotech.com','HR','Recruiter','Patna','InfoTech'),
(7,'Vikas','Yadav','vikas.yadav@bizcorp.com','Sales','Sales Executive','Jaipur','BizCorp'),
(8,'Karan','Malhotra','karan.m@techsoft.com','IT','Team Lead','Bangalore','TechSoft'),
(9,'Sneha','Patel','sneha.patel@finserve.com','Finance','Analyst','Ahmedabad','FinServe'),
(10,'Arjun','Rana','arjun.rana@techsoft.com','IT','Developer','Chandigarh','TechSoft'),

(11,'Priya','Singh','priya.singh@infotech.com','HR','HR Manager','Lucknow','InfoTech'),
(12,'Manish','Tiwari','manish.t@bizcorp.com','Sales','Manager','Indore','BizCorp'),
(13,'Riya','Agarwal','riya.agarwal@finserve.com','Finance','Accountant','Agra','FinServe'),
(14,'Deepak','Joshi','deepak.j@techsoft.com','IT','Tester','Udaipur','TechSoft'),
(15,'Sunita','Rao','sunita.rao@infotech.com','HR','Trainer','Hyderabad','InfoTech'),
(16,'Mohit','Bansal','mohit.b@bizcorp.com','Sales','Sales Lead','Delhi','BizCorp'),
(17,'Kavita','Nair','kavita.nair@finserve.com','Finance','Manager','Kochi','FinServe'),
(18,'Nitin','Kapoor','nitin.k@techsoft.com','IT','Architect','Gurgaon','TechSoft'),
(19,'Ayesha','Khan','ayesha.khan@infotech.com','HR','Recruiter','Bhopal','InfoTech'),
(20,'Suresh','Patil','suresh.p@bizcorp.com','Sales','Executive','Nagpur','BizCorp'),

(21,'Ramesh','Iyer','ramesh.i@finserve.com','Finance','Analyst','Chennai','FinServe'),
(22,'Alok','Mishra','alok.m@techsoft.com','IT','Developer','Prayagraj','TechSoft'),
(23,'Shweta','Jain','shweta.j@infotech.com','HR','Coordinator','Kota','InfoTech'),
(24,'Tarun','Khanna','tarun.k@bizcorp.com','Sales','Manager','Delhi','BizCorp'),
(25,'Pankaj','Saxena','pankaj.s@finserve.com','Finance','Auditor','Meerut','FinServe'),

(26,'Divya','Bhat','divya.b@techsoft.com','IT','UI Designer','Mysore','TechSoft'),
(27,'Ankit','Pandey','ankit.p@infotech.com','HR','Executive','Varanasi','InfoTech'),
(28,'Sonal','Chopra','sonal.c@bizcorp.com','Sales','Coordinator','Amritsar','BizCorp'),
(29,'Harish','Meena','harish.m@finserve.com','Finance','Clerk','Ajmer','FinServe'),
(30,'Mehul','Desai','mehul.d@techsoft.com','IT','DevOps','Surat','TechSoft'),

(31,'Isha','Kapoor','isha.k@infotech.com','HR','HR Executive','Panipat','InfoTech'),
(32,'Gautam','Roy','gautam.r@bizcorp.com','Sales','Executive','Kolkata','BizCorp'),
(33,'Nisha','Arora','nisha.a@finserve.com','Finance','Analyst','Faridabad','FinServe'),
(34,'Yogesh','Saini','yogesh.s@techsoft.com','IT','Tester','Rohtak','TechSoft'),
(35,'Pallavi','Kulkarni','pallavi.k@infotech.com','HR','Trainer','Solapur','InfoTech'),

(36,'Sanjay','Gupta','sanjay.g@bizcorp.com','Sales','Director','Delhi','BizCorp'),
(37,'Ritu','Sharma','ritu.s@finserve.com','Finance','Manager','Shimla','FinServe'),
(38,'Aman','Kohli','aman.k@techsoft.com','IT','Developer','Jammu','TechSoft'),
(39,'Monika','Bedi','monika.b@infotech.com','HR','Coordinator','Ambala','InfoTech'),
(40,'Prakash','Yadav','prakash.y@bizcorp.com','Sales','Executive','Ballia','BizCorp'),

(41,'Sameer','Ali','sameer.a@finserve.com','Finance','Analyst','Aligarh','FinServe'),
(42,'Rohini','Das','rohini.d@techsoft.com','IT','Product Owner','Bhubaneswar','TechSoft'),
(43,'Imran','Shaikh','imran.s@infotech.com','HR','Recruiter','Aurangabad','InfoTech'),
(44,'Sheetal','Joshi','sheetal.j@bizcorp.com','Sales','Coordinator','Nashik','BizCorp'),
(45,'Naveen','Kumar','naveen.k@finserve.com','Finance','Auditor','Hapur','FinServe'),

(46,'Bhavya','Singhal','bhavya.s@techsoft.com','IT','Developer','Ghaziabad','TechSoft'),
(47,'Lokesh','Purohit','lokesh.p@infotech.com','HR','Trainer','Jodhpur','InfoTech'),
(48,'Priti','Seth','priti.s@bizcorp.com','Sales','Manager','Delhi','BizCorp'),
(49,'Ajay','Rawat','ajay.r@finserve.com','Finance','Clerk','Dehradun','FinServe'),
(50,'Tanya','Mathur','tanya.m@techsoft.com','IT','Business Analyst','Jaipur','TechSoft');



select * from employees;

-- string function --
-- upper()
select upper(first_name)  from employees;

-- lower()
select lower(last_name) from employees;


-- length
select length(email) from employees;


-- substring
select last_name,  substring(first_name , 1 , 3) as short_name from employees;





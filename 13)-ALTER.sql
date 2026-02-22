-- ALTER IN SQL --
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    first_name VARCHAR(30),
    last_name VARCHAR(30),
    gender VARCHAR(10),
    class VARCHAR(10),
    marks INT,
    city VARCHAR(30)
);


INSERT INTO students VALUES
(1,'Amit','Sharma','Male','10th',85,'Delhi'),
(2,'Pooja','Verma','Female','10th',72,'Noida'),
(3,'Rahul','Singh','Male','12th',90,'Lucknow'),
(4,'Neha','Gupta','Female','12th',65,'Kanpur'),
(5,'Rohit','Yadav','Male','11th',55,'Jaipur'),
(6,'Anjali','Mehta','Female','11th',78,'Mumbai'),
(7,'Suresh','Patel','Male','10th',40,'Ahmedabad'),
(8,'Kiran','Rao','Female','12th',88,'Hyderabad'),
(9,'Vikas','Malhotra','Male','11th',33,'Delhi'),
(10,'Sneha','Joshi','Female','10th',95,'Pune'),

(11,'Manish','Tiwari','Male','12th',68,'Indore'),
(12,'Riya','Agarwal','Female','11th',81,'Agra'),
(13,'Deepak','Kumar','Male','10th',59,'Patna'),
(14,'Sunita','Nair','Female','12th',74,'Kochi'),
(15,'Aakash','Bansal','Male','11th',92,'Meerut'),
(16,'Priya','Chopra','Female','10th',47,'Amritsar'),
(17,'Nitin','Saxena','Male','12th',36,'Bareilly'),
(18,'Pallavi','Kulkarni','Female','11th',66,'Solapur'),
(19,'Mohit','Jain','Male','10th',88,'Udaipur'),
(20,'Kavita','Sharma','Female','12th',52,'Shimla');


SELECT * FROM students;

-- ALTER 

-- add new columns
ALTER TABLE students
add column email varchar(100)

select * from students

update students
set email = 'tiwarimansih1234@gmail.com'
where student_id = 1 

--
update students 
set email = concat(lower(first_name) , student_id , '@gmail.com')
where student_id = 2


select * from students


-- remove table
ALTER TABLE STUDENTS
drop column email;

select * from students



-- rename a table --
ALTER TABLE STUDENTS
RENAME GENDER TO SEX 

select * from students;





-- basic qustion for solving 

-- Add a new column email of type VARCHAR(100) to the students table.
ALTER TABLE STUDENTS
ADD COLUMN EMAIL VARCHAR(100)


-- Add a new column phone_number of type BIGINT.
ALTER TABLE STUDENTS
ADD COLUMN PHONE_NUMBER VARCHAR(100);

-- Add a column date_of_birth with DATE data type.
ALTER TABLE STUDENTS
ADD  COLUMN DATE_OF_BIRTH DATE ;

UPDATE STUDENTS
SET date_of_birth = current_date

-- where student_id in (1,2,3,4,5)
-- where student_id = 1
-- where student_id between 1 and 10;

SELECT * FROM STUDENTS;


-- Increase the size of the city column from VARCHAR(30) to VARCHAR(50).
ALTER TABLE STUDENTS
ALTER COLUMN CITY TYPE VARCHAR(50);

SELECT * FROM STUDENTS;


-- Rename the column gender to student_gender.

ALTER TABLE STUDENTS
RENAME COLUMN SEX TO STUDENT_GANDER;



-- rename a t table

alter table students
rename to students_data


select * from students_data


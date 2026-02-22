-- CURD OPREATION --


-- cretae table
CREATE TABLE STUDENT (
STUDENT_ID INT,
student_name VARCHAR(50),
age INT  
);


-- insert data --
insert into STUDENT (student_id , student_name ,age)
values(1 , 'manish', 21),
	(2 , 'harsh' , 22)


select * from student;




-- UPDATE DATA 
update student  
set age = 23
where student_id = 2

select * from student;


-- delete data --
delete from student
where student_id = 1

select * from student



-- read data --

select student_name from student;
select * from student;






-- BASIC CURD QUSTION SOLVE --

-- Q1.create a new data set table:
create table students;
id int,
name varchar(100),
age int,
cource varchar(100)

-- Q2.Insert students:
insert into students(id , name , age , cource)
values
	(1 , 'mas')
-- Q3.(READ)Display all records from student table.
-- Q4.Display only student_name and age.
-- Q5. students whose age is greater than 21
-- Q6.Display student details where student_id = 2.
-- Q7.Update age to 23 where student_id = 1.
-- Q8.Change student_name to "Ankit" where student_id = 4.
-- Q9.Delete student record where student_id = 6.
-- Q9.Delete student record where student_id = 6.



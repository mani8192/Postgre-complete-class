-- ONE TO MANY RELATIONSHIP 

-- table 1
CREATE TABLE student_detail(
student_id serial primary key ,
name varchar(100),
age int ,
city varchar(100)
);


INSERT INTO student_detail (name, age, city) VALUES
('Amit Sharma', 20, 'Delhi'),
('Pooja Verma', 21, 'Noida'),
('Rahul Singh', 22, 'Lucknow'),
('Neha Gupta', 20, 'Kanpur'),
('Rohit Yadav', 23, 'Jaipur');


CREATE TABLE course_detail(
    course_id SERIAL PRIMARY KEY,
    course_name VARCHAR(100),
    student_id INT,
    course_price INT,
    FOREIGN KEY (student_id) REFERENCES student_detail(student_id)
);

INSERT INTO course_detail (course_name, student_id, course_price) VALUES
('Python', 1, 5000),
('SQL', 1, 3000),

('Web Development', 2, 8000),

('Python', 3, 5000),
('Data Analysis', 3, 7000),

('Java', 4, 6000),

('SQL', 5, 3000),
('Cloud Basics', 5, 9000);


select * 
from student_detail sd
join course_detail  cd
on sd.student_id = cd.student_id




-- Basic SQL Practice Questions (5)

-- Display all students from the student_detail table.
select name from student_detail;

-- Show all courses from the course_detail table.
select course_name from course_detail;

-- Display student name and city along with their course name.
select 
	name , 
	city,
	course_name
	from student_detail sd 
	join course_detail cd 
	on sd.student_id = cd.student_id;
	

-- Show all courses taken by the student whose name is 'Amit Sharma'.
select 
	name , 
	course_name
	from student_detail sd 
	join course_detail cd 
	on sd.student_id = cd.student_id
	where name = 'Amit Sharma'


-- Display student name and course price for all students.
select 
	name,
	course_price
	from student_detail sd
	join course_detail cd
	on sd.student_id = cd.student_id;






-- Data type and constraints --

-- numerical data type --
CREATE TABLE numeric_data (
id SERIAL,
age SMALLINT,
price NUMERIC(4,2),
rating REAL
);

INSERT INTO numeric_data(age , price , rating)
values
	(21 , 20.00 , 3.4),
	(22 , 30.47 , 4.2)

select * from numeric_data;




-- string data type --
CREATE TABLE string(
name char(50),
course varchar(50),
bio text
);

insert into string(name ,course , bio)
values
	('manish tiwari' , 'BCA' , 'hello i am a python devloper'),
	('anna' , 'B.TECH' , 'he is devloper')


select * from string;





-- constraints --
create table constrain(
id serial ,
name char(50) not null,
email text unique ,
create_at time default now (),
age int check (age >= 18)
);


insert into constrain(name , email , age)
values 
	('manish tiwari' , 'tiwarimansih4277' , 21),
	('harsh' , 'harsh245' , 22) , 
	('kelly' , 'kellyy4553' , 32),
	('john' , 'john457' , 30)

select * from constrain;




-- Q1 create a employees table it has include :-

create table employees(
-- employee_id → integer
id int ,

-- name → text (max 100)
name text,

-- salary → decimal
salary decimal(8,2)
)

insert into employees(id , name , salary)
values
	(1 , 'manish tiwari' , 400000.45)

select * from employees;

	


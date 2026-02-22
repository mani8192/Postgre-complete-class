-- one to one relationship

CREATE TABLE persons (
    person_id INT PRIMARY KEY,
    full_name VARCHAR(50),
    date_of_birth DATE,
    city VARCHAR(30)
);


INSERT INTO persons VALUES
(1, 'Amit Sharma', '1998-05-12', 'Delhi'),
(2, 'Pooja Verma', '1999-08-21', 'Noida'),
(3, 'Rahul Singh', '1997-03-15', 'Lucknow'),
(4, 'Neha Gupta', '2000-01-10', 'Kanpur'),
(5, 'Manish Tiwari', '2004-07-19', 'Indore');


CREATE TABLE passports (
    passport_id INT PRIMARY KEY,
    passport_number VARCHAR(20) UNIQUE,
    issue_date DATE,
    expiry_date DATE,
    person_id INT UNIQUE,
    FOREIGN KEY (person_id) REFERENCES persons(person_id)
);



INSERT INTO passports VALUES
(101, 'P1234567', '2018-06-01', '2028-06-01', 1),
(102, 'P2345678', '2019-09-10', '2029-09-10', 2),
(103, 'P3456789', '2017-04-20', '2027-04-20', 3),
(104, 'P4567890', '2020-02-15', '2030-02-15', 4),
(105, 'P5678901', '2022-08-01', '2032-08-01', 5);


select * from  persons;



-- join a table to each other 

select 
	s.person_id,
	s.full_name,
	s.date_of_birth,
	s.city,
	sp.passport_id ,
	sp.passport_number,
	sp. issue_date,
	sp.expiry_date,
    sp. person_id
from persons s
join passports  sp
on s.person_id = sp.person_id;



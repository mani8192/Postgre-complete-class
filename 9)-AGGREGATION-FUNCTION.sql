CREATE TABLE company_staff (
    staff_id INT,
    full_name VARCHAR(100),
    role VARCHAR(50),
    city VARCHAR(50),
    monthly_salary INT,
    years_of_service INT
);


INSERT INTO company_staff 
(staff_id, full_name, role, city, monthly_salary, years_of_service)
VALUES
(201, 'Rakesh Kumar', 'Manager', 'Delhi', 85000, 10),
(202, 'Simran Kaur', 'Executive', 'Chandigarh', 42000, 3),
(203, 'Aftab Ali', 'Analyst', 'Mumbai', 65000, 6),
(204, 'Neelam Sharma', 'HR', 'Jaipur', 48000, 4),
(205, 'Varun Mehta', 'Executive', 'Ahmedabad', 39000, 2),
(206, 'Pinky Verma', 'Analyst', 'Indore', 72000, 7),
(207, 'Mohit Jain', 'Manager', 'Bhopal', 90000, 12),
(208, 'Kiran Rao', 'HR', 'Hyderabad', 52000, 5),
(209, 'Sahil Gupta', 'Support', 'Noida', 31000, 1),
(210, 'Anita Das', 'Support', 'Kolkata', 34000, 2);



SELECT * FROM company_staff;


-- aggregation function 

-- count -
select count(*) from company_staff;
select count(city) from company_staff;


-- sum --
select sum(monthly_salary) from company_staff;


-- avrage
select avg(monthly_salary) from company_staff;

-- min
select min(monthly_salary) from company_staff;


-- max
select max(monthly_salary) from company_staff;



-- PRACTISE QUSTION 

-- Select all records from a table products.

select * from filpkart;

-- Display only name and price from products.
select name , price from filpkart;

-- Find all products where price > 500.
select * from filpkart where price > 500

-- Show products belonging to the category 'mobile'.
select * from filpkart where catgory in ('Mobile');

-- Find products whose price is between 1000 and 5000.
select * from filpkart where price between 1000 and 2000;


-- Display unique categories from the table.
SELECT DISTINCT catgory FROM filpkart;


-- Sort products by price ascending.
SELECT * FROM filpkart ORDER BY PRICE;


-- Sort products by price descending.
SELECT * FROM filpkart ORDER BY PRICE DESC;


-- Count total number of catgory.
SELECT count(catgory) from filpkart;

-- Find the maximum price of a product.
select name , price 
from filpkart
where price = (select max(price) from filpkart);

-- Q1--DISPLAY THE CHIPASET PRICE WITH NAME --
select name , price 
from filpkart
where price = (select  min(price) from filpkart)


-- Q2-- find the avarge price of product that belong to mobile and laptop or headphone category
SELECT AVG(price)
FROM filpkart
WHERE catgory IN ('mobile', 'laptop', 'headphone');



select * from filpkart;


--  Filtering & Sorting

-- Display all products whose price is greater than 1500, sorted by price descending.

select * from filpkart where price > 1500  order by price desc

-- Display products from mobile and laptop category, sorted by price ascending.
select catgory , price from filpkart where catgory between 'Laptop' and 'Mobile' order by price asc;

-- Display products not belonging to mobile category.
select catgory from filpkart where catgory not in ('Mobile')





create table filpkart(
product_id serial ,
name varchar(100) not null,
sku_code varchar(100) unique not null,
price numeric(8,2) check (price >= 0),
stock_quantity int default 0 check (stock_quantity >= 0),
is_available BOOLEAN DEFAULT TRUE,
catgory text,
adedd_data date default current_date ,
last_update timestamp default now()
);

INSERT INTO filpkart (name, sku_code, price, stock_quantity, catgory)
VALUES
	('Samsung Galaxy S21 FE','SKU-SAM-001',34999,25,'Mobile'),
	('Redmi Note 13 Pro','SKU-RED-002',25999,40,'Mobile'),
	('Apple iPhone 13','SKU-APP-003',52999,15,'Mobile'),
	('HP Pavilion 15','SKU-HP-004',58999,10,'Laptop'),
	('Dell Inspiron 15','SKU-DEL-005',54999,12,'Laptop'),
	('Boat Rockerz 450','SKU-BOAT-006',1499,60,'Headphones'),
	('Noise ColorFit Pro','SKU-NOI-007',2999,35,'Smartwatch'),
	('Mi Smart LED TV 43','SKU-MI-008',25999,8,'Television'),
	('Philips Induction','SKU-PHI-009',3299,20,'Home Appliance'),
	('JBL Go 3 Speaker','SKU-JBL-010',2799,45,'Speaker');

select * from filpkart;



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







-- CLAUSES IN SQL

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

INSERT INTO filpkart(name, sku_code, price, stock_quantity, is_available, catgory)
VALUES
('Samsung Galaxy S21 FE', 'SKU-MOB-001', 34999.00, 25, TRUE, 'Mobile'),
('Redmi Note 13 Pro',    'SKU-MOB-002', 25999.00, 40, TRUE, 'Mobile'),
('MI Power Bank 20000mAh','SKU-ACC-012', 2199.00, 50, TRUE, 'Accessories'),
('Lenovo IdeaPad 3',     'SKU-LAP-007', 47999.00, 8,  TRUE, 'Laptop'),
('Asus VivoBook 14',     'SKU-LAP-008', 51999.00, 9,  TRUE, 'Laptop'),
('Apple iPhone 13',      'SKU-MOB-003', 52999.00, 15, TRUE, 'Mobile'),
('Realme Narzo 60',      'SKU-MOB-004', 17999.00, 30, TRUE, 'Mobile'),
('Noise ColorFit Pro',   'SKU-ACC-011', 2999.00, 35, TRUE, 'Accessories'),
('HP Pavilion 15',       'SKU-LAP-005', 58999.00, 10, TRUE, 'Laptop'),
('Dell Inspiron 15',     'SKU-LAP-006', 54999.00, 12, TRUE, 'Laptop'),
('Boat Rockerz 450',     'SKU-ACC-009', 1499.00, 60, TRUE, 'Accessories'),
('JBL Go 3 Speaker',     'SKU-ACC-010', 2799.00, 45, TRUE, 'Accessories')


--CLAUSES--
-- SELECT
-- FROM 
-- WHERE 
-- GROUP BY 
-- HAVING
-- ORDER BY
-- LIMIT
-- DISTINCT


-- SOLVING QUSTION --
-- 1-show the name and price of all product 
select name , price from filpkart;

-- 2-show all product where the category in electronic
select *  from filpkart where catgory = 'Laptop';

-- 3-group product by category show each category onec
select catgory from filpkart Group by catgory;

-- 4-show category that have more the 1 product use after group by 
select catgory , count(*) from filpkart
Group by catgory
having count(*) > 1;

-- 5-show all product shoted by ascending
select * from filpkart order by price;

-- 6-show only  the first 3 product from the table
select * from filpkart limit 3;

-- 7-show product name as item_name and price as item_price
select name as item_name , price as item_price from filpkart;

-- 8-show all the uniuqe category from the product
select Distinct catgory from filpkart;



select * from filpkart;

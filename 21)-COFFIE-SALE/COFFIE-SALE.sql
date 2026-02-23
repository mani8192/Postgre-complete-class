CREATE TABLE coffee_sale (
transaction_id INT PRIMARY KEY,
transaction_date DATE,
transaction_time TIME,
transaction_qty BIGINT,
store_id INT,
store_location TEXT,
product_id INT,
unit_price DECIMAL(10,2),
product_category TEXT,
product_type TEXT,
product_detail TEXT
);


SELECT * FROM  coffee_sale;



SELECT COUNT(*) FROM coffee_sale;


COPY coffee_sale(transaction_id,transaction_date,transaction_time,transaction_qty,store_id,store_location,product_id,unit_price,product_category,product_type,product_detail)
FROM 'G:\DATABASE-POSTGRESQL_CLASS\Untitled spreadsheet - Transactions.csv'
DELIMITER ','
CSV HEADER;


SELECT * FROM  coffee_sale;



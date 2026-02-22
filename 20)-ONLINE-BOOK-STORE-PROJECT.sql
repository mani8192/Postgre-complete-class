-- ONLINE-BOOK-STORE-PROJECT

-- CREATE BOOK TABLE
CREATE TABLE BOOK(
BOOK_ID SERIAL PRIMARY KEY,
TITLE VARCHAR(100),
AUTHER VARCHAR(100),
GENRE VARCHAR(100),
PUBLISH_YEAR INT,
PRICE NUMERIC(10,2),
STOCK INT
);


-- CRETAE CUSTOMER TABLE 
CREATE TABLE CUSTOMER(
CUSTOMER_ID SERIAL PRIMARY KEY ,
NAME VARCHAR(100),
EMAIL VARCHAR(100),
PHONE VARCHAR(100),
CITY VARCHAR(100),
COUNTRY VARCHAR(100)
);


-- ORDER TABLE 
CREATE TABLE ORDERS(
ORDER_ID SERIAL PRIMARY KEY,
ORDER_DATE DATE,
QUANTITY INT ,
TOTAL_AMOUNT NUMERIC (10,2),
CUSTOMER_ID INT REFERENCES CUSTOMER(CUSTOMER_ID),
BOOK_ID INT REFERENCES BOOK(BOOK_ID)
);

SELECT * FROM CUSTOMER;
SELECT * FROM BOOK;
SELECT * FROM ORDERS;


-- IMPORT DATA INTO CUSTOMER TABLE
COPY CUSTOMER ( CUSTOMER_ID ,NAME , EMAIL , PHONE , CITY , COUNTRY)
FROM 'G:\DATABASE-POSTGRESQL_CLASS\Customers.csv'
CSV HEADER



-- IMPORT DATE INTO BOOK TABLE
COPY BOOK (BOOK_ID , TITLE , AUTHER , GENRE , PUBLISH_YEAR ,PRICE, STOCK)
FROM 'G:\DATABASE-POSTGRESQL_CLASS\Books.csv'
CSV HEADER

SELECT * FROM BOOK;



-- IMPORT DATA INTO ORDER TABLE
COPY ORDERS (ORDER_ID, ORDER_DATE, QUANTITY, TOTAL_AMOUNT, CUSTOMER_ID, BOOK_ID)
FROM 'G:\DATABASE-POSTGRESQL_CLASS\Orders.csv'
CSV HEADER;


SELECT * FROM ORDERS;

SELECT * FROM BOOK;

-- SOLVING QUSTION --

-- 1-RETRIVE ALL BOOK IN THE 'FUNCTION' GENRE--
SELECT * FROM BOOK
WHERE GENRE = 'Fiction';


-- 2-find book publish after the year 1950--
select * from book
where publish_year > 1950;


-- 3-list all costomer from the canada --
select * from customer
where country = 'Canada';


-- 4-show orders pleacd in novmber 2023;
select * from orders
where order_date between '2023-11-01' and '2023-11-30';


-- 5-retrive the total stock of books availble;
select  sum(stock) as total_stock from book;


-- 6-find the detail of the most expensive book;
select max(price) from book;


-- 7-show all customer who order more then 1 quantity of a book;
select * from orders
where quantity > 1;


-- 8-retrive all order where the total amount excecds 20 ;
select  * from orders
where total_amount > 20;

-- 9-list all gernres avalible in the book table ;
SELECT DISTINCT genre
FROM book;



-- 10- find the book with lowest stock
select min(price) from book;


-- 11-calculate the total revenue genrated from all orders;
select sum(total_amount) as total_revenue from orders;



SELECT * FROM CUSTOMER;
SELECT * FROM BOOK;
SELECT * FROM ORDERS;





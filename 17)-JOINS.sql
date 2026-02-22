-- table 1 

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);

INSERT INTO customers VALUES
(1, 'Amit Sharma', 'Delhi'),
(2, 'Pooja Verma', 'Noida'),
(3, 'Rahul Singh', 'Lucknow'),
(4, 'Neha Gupta', 'Kanpur'),
(5, 'Rohit Yadav', 'Jaipur'),
(6, 'Suresh Patel', 'Ahmedabad');



-- table 2 --
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    customer_id INT,
    order_amount INT
	-- foreign key (customer_id) references customer(customer_id)
);

INSERT INTO orders VALUES
(101, '2026-01-01', 1, 5000),
(102, '2026-01-03', 1, 3000),
(103, '2026-01-05', 2, 7000),
(104, '2026-01-07', 3, 4500),
(105, '2026-01-08', 3, 2000),
(106, '2026-01-10', 4, 6000),
(107, '2026-01-12', 7, 8000),
(108, '2026-01-14', 8, 6500);




-- simple join 
select * 
from customers as c
join orders as o
on c.customer_id = o.customer_id;




-- inner join 
select customer_name ,
		order_amount
		inner from customers c
		join orders o
		on c.customer_id = o.customer_id;


--
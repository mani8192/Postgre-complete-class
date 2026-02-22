CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    sale_date DATE,
    customer_name VARCHAR(50),
    product_name VARCHAR(50),
    category VARCHAR(30),
    quantity INT,
    unit_price INT,
    total_amount INT,
    payment_mode VARCHAR(20),
    city VARCHAR(30),
    sale_status VARCHAR(20)
);


INSERT INTO sales VALUES
(1, '2026-01-01', 'Amit Sharma', 'iPhone 14', 'Mobile', 1, 70000, 70000, 'CARD', 'Delhi', 'COMPLETED'),
(2, '2026-01-02', 'Pooja Verma', 'Samsung S21', 'Mobile', 1, 60000, 60000, 'UPI', 'Noida', 'COMPLETED'),
(3, '2026-01-03', 'Rahul Singh', 'HP Laptop', 'Laptop', 1, 55000, 55000, 'NETBANKING', 'Lucknow', 'COMPLETED'),
(4, '2026-01-04', 'Neha Gupta', 'Dell Laptop', 'Laptop', 1, 65000, 65000, 'CARD', 'Kanpur', 'CANCELLED'),
(5, '2026-01-05', 'Rohit Yadav', 'Boat Headphone', 'Accessory', 2, 2000, 4000, 'UPI', 'Jaipur', 'COMPLETED'),
(6, '2026-01-06', 'Kiran Patel', 'Sony Headphone', 'Accessory', 1, 3500, 3500, 'CASH', 'Ahmedabad', 'COMPLETED'),
(7, '2026-01-07', 'Suman Das', 'iPad', 'Tablet', 1, 50000, 50000, 'CARD', 'Kolkata', 'COMPLETED'),
(8, '2026-01-08', 'Anjali Mehta', 'OnePlus Mobile', 'Mobile', 1, 45000, 45000, 'UPI', 'Mumbai', 'COMPLETED'),
(9, '2026-01-09', 'Vikas Malhotra', 'MacBook Air', 'Laptop', 1, 95000, 95000, 'NETBANKING', 'Delhi', 'COMPLETED'),
(10, '2026-01-10', 'Sneha Joshi', 'Wireless Mouse', 'Accessory', 3, 800, 2400, 'CASH', 'Pune', 'COMPLETED'),
(11, '2026-01-11', 'Manish Tiwari', 'Keyboard', 'Accessory', 1, 1500, 1500, 'UPI', 'Indore', 'COMPLETED'),
(12, '2026-01-12', 'Riya Agarwal', 'Smart Watch', 'Wearable', 1, 12000, 12000, 'CARD', 'Agra', 'COMPLETED');



select * from sales;


-- view 
-- accses mobile all data 

create view mobile_data as 
select * 
from sales
where category = 'Mobile';




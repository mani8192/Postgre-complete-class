CREATE TABLE flight_tickets (
    ticket_id INT PRIMARY KEY,
    passenger_name VARCHAR(50),
    flight_name VARCHAR(30),
    source_city VARCHAR(30),
    destination_city VARCHAR(30),
    travel_class VARCHAR(15),
    ticket_price INT,
    delay_minutes INT,
    baggage_kg INT,
    ticket_status VARCHAR(20)
);


INSERT INTO flight_tickets VALUES
(1, 'Amit Sharma', 'IndiGo', 'Delhi', 'Mumbai', 'Economy', 4500, 0, 15, 'Confirmed'),
(2, 'Pooja Verma', 'Air India', 'Delhi', 'Bangalore', 'Business', 12000, 25, 25, 'Confirmed'),
(3, 'Rahul Singh', 'SpiceJet', 'Lucknow', 'Delhi', 'Economy', 3800, 60, 20, 'Delayed'),
(4, 'Neha Gupta', 'Vistara', 'Mumbai', 'Chennai', 'Business', 15000, 0, 30, 'Confirmed'),
(5, 'Rohit Yadav', 'IndiGo', 'Jaipur', 'Delhi', 'Economy', 3200, 90, 18, 'Delayed'),

(6, 'Anjali Mehta', 'Air India', 'Mumbai', 'Kolkata', 'Economy', 5200, 10, 15, 'Confirmed'),
(7, 'Suresh Patel', 'SpiceJet', 'Ahmedabad', 'Delhi', 'Economy', 2900, 0, 12, 'Cancelled'),
(8, 'Kiran Rao', 'Vistara', 'Hyderabad', 'Mumbai', 'Business', 18000, 0, 35, 'Confirmed'),
(9, 'Vikas Malhotra', 'IndiGo', 'Delhi', 'Pune', 'Economy', 4100, 45, 20, 'Delayed'),
(10, 'Sneha Joshi', 'Air India', 'Pune', 'Delhi', 'Business', 13500, 0, 28, 'Confirmed'),

(11, 'Manish Tiwari', 'IndiGo', 'Indore', 'Delhi', 'Economy', 3600, 0, 15, 'Confirmed'),
(12, 'Riya Agarwal', 'SpiceJet', 'Agra', 'Mumbai', 'Economy', 3300, 70, 18, 'Delayed'),
(13, 'Deepak Kumar', 'Vistara', 'Patna', 'Delhi', 'Business', 16000, 0, 32, 'Confirmed'),
(14, 'Sunita Nair', 'Air India', 'Kochi', 'Bangalore', 'Economy', 4800, 20, 15, 'Confirmed'),
(15, 'Aakash Bansal', 'IndiGo', 'Meerut', 'Delhi', 'Economy', 3100, 0, 10, 'Confirmed');


select * from flight_tickets;



-- case statement---
SELECT
    passenger_name,
    flight_name,
    ticket_price,
    CASE
        WHEN ticket_price > 10000 THEN 'Business_Class'
        WHEN ticket_price BETWEEN 1000 AND 10000 THEN 'Economy'
        ELSE 'Lower_Class'
    END AS price_tag
FROM flight_tickets;


select * from flight_tickets;


-- basic quston --

-- BASIC LEVEL
-- Display passenger_name, ticket_price, and a new column price_category:
-- Low → ticket_price < 3000
-- Medium → ticket_price between 3000 and 8000
-- High → ticket_price > 8000
select 
	passenger_name,
	flight_name,
	ticket_price,
	case 
		when ticket_price < 3000 then 'low-price'
		when ticket_price between 3000 and 8000  then 'medium-price'
		when ticket_price > 8000 then 'low-price'

		END AS PRICE_CATEGORY
		from flight_tickets;
	
	
select * from  flight_tickets;





select max(delay_minutes) from  flight_tickets; 
-- Task:
-- Display the following columns from flight_tickets:
-- passenger_name
-- delay_minutes
-- A new column called delay_level using CASE
-- Rules for delay_level:
-- On Time → delay_minutes = 0
-- Minor Delay → delay_minutes BETWEEN 1 AND 30
-- Major Delay → delay_minutes > 30
select * from  flight_tickets; 


select 
	passenger_name,
	delay_minutes,
	case
		when delay_minutes = 0 then 'on time'
		when delay_minutes between 1 and 30 then 'minor delay'
		when delay_minutes > 30 then 'major delay'

		end as delay_level
		from flight_tickets; 

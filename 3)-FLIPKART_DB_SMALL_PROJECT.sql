-- basic flipkart data create -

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
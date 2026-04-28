CREATE DATABASE SalesManagement_DB;
USE SalesManagement_DB;

-- DROP DATABASE SalesManagement_DB;

CREATE TABLE Products (
	product_id Int primary key auto_increment,
    product_name Varchar(255) Not Null,
    product_manufacturer Varchar(255) Not null Default 'Unknown',
    product_price Decimal(18, 2) Not null,
    product_quantity Int Not null
);

CREATE TABLE Customers (
	customer_id Int primary key auto_increment,
    full_name Varchar(255) Not null,
    email varchar(255) Not null,
    phone varchar(15),
    address varchar(255) Not null
);

CREATE TABLE Orders (
	order_id VARCHAR(10) PRIMARY KEY,
    ordered_date timestamp default current_timestamp,
    total_price Decimal(18, 2) Not null,
    customer_id int, 
    Foreign Key (customer_id) references customers(customer_id) ON DELETE CASCADE
);

CREATE TABLE Order_Details (
	order_id Varchar(10),
    product_id Int,
	price Decimal(18, 2) Not null,
    quantity Int Not null,
    
    Primary Key (order_id, product_id),
    Foreign Key (product_id) References Products(product_id) ON DELETE CASCADE,
    Foreign Key (order_id) References Orders(order_id) ON DELETE CASCADE
);

ALTER TABLE Orders ADD Note TEXT;
ALTER TABLE Products CHANGE product_manufacturer Nha_San_Xuat Varchar(255);
DROP TABLE Order_Details, Orders;


INSERT INTO Products (product_name, Nha_San_Xuat, product_price, product_quantity) 
VALUES 
('iPhone 15', 'Apple', 15000000, 10),
('MacBook Air M2', 'Apple', 18000000, 5),
('Ram Corsair Vengeance RGB 16GB', 'Corsair', 8000000, 7),
('Chip xử lý Intel Core i7 14700', 'Intel', 11500000, 9),
('Chip xử lý AMD Ryzen 3 3200G', 'AMD', 1800000, 15),
('Laptop gaming Lenovo LOQ ', 'Lenovo', 38000000, 3);

INSERT INTO Customers (full_name, email, phone, address) 
VALUES 
('Nguyễn Văn A', 'anv@gmail.com', '0911000001', 'TP.HCM'),
('Nguyễn Văn B', 'bnv@gmail.com', '0911000002', 'Hà Nội'),
('Nguyễn Văn C', 'cnv@gmail.com', '0911000003', 'TP.HCM'),
('Nguyễn Văn D', 'dnv@gmail.com', '0911000004', 'Bắc Giang'),
('Nguyễn Văn E', 'env@gmail.com', '0911000005', 'Huế'),
('Nguyễn Văn F', 'fnv@gmail.com', null,'Đà Nẵng'),
('Nguyễn Văn G', 'gnv@gmail.com', null ,'Bến Tre'),
('Nguyễn Văn H', 'hnv@gmail.com', '0911000008', 'Thanh Hóa');

INSERT INTO Orders (order_id, customer_id, total_price) 
VALUES 
('DH001', 1, 33000000),
('DH002', 2, 16000000),
('DH003', 3, 29500000),
('DH004', 4, 11500000),
('DH005', 5, 38000000);

INSERT INTO Order_Details (order_id, product_id, price, quantity) 
VALUES 
('DH001', 1, 15000000, 1),
('DH001', 2, 18000000, 1),
('DH002', 3, 8000000, 2),
('DH003', 4, 11500000, 1),
('DH003', 5, 1800000, 1),
('DH004', 4, 11500000, 1),
('DH005', 6, 38000000, 1);

UPDATE Products 
SET product_price = product_price * 1.1
Where Nha_San_Xuat = 'Apple';

Delete From Customers
Where phone is Null;

Select * 
From Products
Where product_price between 10000000 and 20000000;

Select * 
From Orders
Where order_id = 'DH001';

Select * 
From Customers
Where 









use ecrd

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(15),
    created_at DATE
);
CREATE TABLE customer_addresses (
    address_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    address TEXT,
    city VARCHAR(50),
    state VARCHAR(50),
    pincode VARCHAR(10),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100)
);
CREATE TABLE subcategories (
    subcategory_id INT PRIMARY KEY AUTO_INCREMENT,
    category_id INT,
    subcategory_name VARCHAR(100),
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    subcategory_id INT,
    price DECIMAL(10,2),
    stock INT,
    FOREIGN KEY (subcategory_id) REFERENCES subcategories(subcategory_id)
);
CREATE TABLE product_images (
    image_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT,
    image_url TEXT,
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE carts (
    cart_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    created_at DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE cart_items (
    cart_item_id INT PRIMARY KEY AUTO_INCREMENT,
    cart_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (cart_id) REFERENCES carts(cart_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    status VARCHAR(50),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    payment_method VARCHAR(50),
    payment_status VARCHAR(50),
    amount DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

CREATE TABLE product_views (
    view_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    product_id INT,
    viewed_at DATETIME,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE reviews (
    review_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    product_id INT,
    rating INT,
    review_text TEXT,
    review_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
CREATE TABLE wishlist (
    wishlist_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    product_id INT,
    added_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE recommendations (
    recommendation_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    product_id INT,
    reason VARCHAR(200),
    score DECIMAL(5,2),
    generated_at DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
INSERT INTO customers (name, email, phone, created_at) VALUES
('Arjun Kumar','arjun@mail.com','9000000001','2025-01-01'),
('Priya Sharma','priya@mail.com','9000000002','2025-01-02'),
('Vikram Reddy','vikram@mail.com','9000000003','2025-01-03'),
('Ananya Iyer','ananya@mail.com','9000000004','2025-01-04'),
('Rahul Nair','rahul@mail.com','9000000005','2025-01-05'),
('Sneha Patil','sneha@mail.com','9000000006','2025-01-06'),
('Karan Mehta','karan@mail.com','9000000007','2025-01-07'),
('Divya Rao','divya@mail.com','9000000008','2025-01-08'),
('Suresh Babu','suresh@mail.com','9000000009','2025-01-09'),
('Meera Nandan','meera@mail.com','9000000010','2025-01-10'),
('Ravi Teja','ravi@mail.com','9000000011','2025-01-11'),
('Lakshmi Devi','lakshmi@mail.com','9000000012','2025-01-12'),
('Amit Joshi','amit@mail.com','9000000013','2025-01-13'),
('Neha Verma','neha@mail.com','9000000014','2025-01-14'),
('Sanjay Gupta','sanjay@mail.com','9000000015','2025-01-15'),
('Pooja Singh','pooja@mail.com','9000000016','2025-01-16'),
('Manoj Kumar','manoj@mail.com','9000000017','2025-01-17'),
('Keerthi S','keerthi@mail.com','9000000018','2025-01-18'),
('Harish Kumar','harish@mail.com','9000000019','2025-01-19'),
('Swathi R','swathi@mail.com','9000000020','2025-01-20'),
('Aravind S','aravind@mail.com','9000000021','2025-01-21'),
('Deepa K','deepa@mail.com','9000000022','2025-01-22'),
('Naveen Raj','naveen@mail.com','9000000023','2025-01-23'),
('Shalini M','shalini@mail.com','9000000024','2025-01-24'),
('Balaji S','balaji@mail.com','9000000025','2025-01-25'),
('Revathi P','revathi@mail.com','9000000026','2025-01-26'),
('Dinesh K','dinesh@mail.com','9000000027','2025-01-27'),
('Hema Latha','hema@mail.com','9000000028','2025-01-28'),
('Gokul Raj','gokul@mail.com','9000000029','2025-01-29'),
('Kavya N','kavya@mail.com','9000000030','2025-01-30'),
('Yogesh P','yogesh@mail.com','9000000031','2025-01-31'),
('Sowmya R','sowmya@mail.com','9000000032','2025-02-01'),
('Prakash V','prakash@mail.com','9000000033','2025-02-02'),
('Vani S','vani@mail.com','9000000034','2025-02-03'),
('Ajay Kumar','ajay@mail.com','9000000035','2025-02-04'),
('Bhavya R','bhavya@mail.com','9000000036','2025-02-05'),
('Ramesh T','ramesh@mail.com','9000000037','2025-02-06'),
('Sandhya K','sandhya@mail.com','9000000038','2025-02-07'),
('Manisha J','manisha@mail.com','9000000039','2025-02-08'),
('Vivek S','vivek@mail.com','9000000040','2025-02-09');
INSERT INTO customer_addresses (customer_id, address, city, state, pincode) VALUES
(1,'Anna Street','Chennai','TN','600001'),
(2,'T Nagar','Chennai','TN','600002'),
(3,'Velachery','Chennai','TN','600003'),
(4,'Adyar','Chennai','TN','600004'),
(5,'Tambaram','Chennai','TN','600005'),
(6,'Porur','Chennai','TN','600006'),
(7,'Guindy','Chennai','TN','600007'),
(8,'Kodambakkam','Chennai','TN','600008'),
(9,'Anna Nagar','Chennai','TN','600009'),
(10,'Mylapore','Chennai','TN','600010'),
(11,'Royapettah','Chennai','TN','600011'),
(12,'Ashok Nagar','Chennai','TN','600012'),
(13,'Vadapalani','Chennai','TN','600013'),
(14,'Perambur','Chennai','TN','600014'),
(15,'Egmore','Chennai','TN','600015'),
(16,'Triplicane','Chennai','TN','600016'),
(17,'Saidapet','Chennai','TN','600017'),
(18,'Thiruvanmiyur','Chennai','TN','600018'),
(19,'Nungambakkam','Chennai','TN','600019'),
(20,'Chrompet','Chennai','TN','600020'),
(21,'Medavakkam','Chennai','TN','600021'),
(22,'Pallikaranai','Chennai','TN','600022'),
(23,'Sholinganallur','Chennai','TN','600023'),
(24,'Perungudi','Chennai','TN','600024'),
(25,'Thoraipakkam','Chennai','TN','600025'),
(26,'Kelambakkam','Chennai','TN','600026'),
(27,'Urapakkam','Chennai','TN','600027'),
(28,'Guduvanchery','Chennai','TN','600028'),
(29,'Avadi','Chennai','TN','600029'),
(30,'Ambattur','Chennai','TN','600030'),
(31,'Korattur','Chennai','TN','600031'),
(32,'Villivakkam','Chennai','TN','600032'),
(33,'Ayanavaram','Chennai','TN','600033'),
(34,'Kolathur','Chennai','TN','600034'),
(35,'Red Hills','Chennai','TN','600035'),
(36,'Puzhal','Chennai','TN','600036'),
(37,'Manali','Chennai','TN','600037'),
(38,'Madhavaram','Chennai','TN','600038'),
(39,'Minjur','Chennai','TN','600039'),
(40,'Sholinganallur Ext','Chennai','TN','600040');
INSERT INTO categories (category_name) VALUES
('Electronics'),
('Fashion'),
('Home & Kitchen'),
('Books'),
('Sports');
INSERT INTO subcategories (category_id, subcategory_name) VALUES
(1,'Mobiles'),
(1,'Laptops'),
(2,'Men Clothing'),
(2,'Women Clothing'),
(3,'Furniture'),
(3,'Kitchen Appliances'),
(4,'Fiction'),
(4,'Academic'),
(5,'Cricket'),
(5,'Fitness');
INSERT INTO products (product_name, subcategory_id, price, stock) VALUES
('iPhone 14',1,80000,10),
('Samsung Galaxy S23',1,65000,12),
('Dell Inspiron Laptop',2,55000,8),
('HP Pavilion Laptop',2,52000,9),
('Men Cotton Shirt',3,799,100),
('Levis Jeans',3,1499,80),
('Women Kurti',4,999,70),
('Silk Saree',4,2500,60),
('Wooden Sofa Set',5,20000,5),
('Dining Table',5,12000,10),
('Prestige Mixer Grinder',6,3500,20),
('Non-stick Cookware Set',6,4000,18),
('Harry Potter Book Set',7,1200,50),
('Wings of Fire',7,350,40),
('NCERT Science Book',8,450,60),
('Quantitative Aptitude',8,600,45),
('Cricket Bat SG',9,1800,30),
('Leather Cricket Ball',9,400,50),
('Adjustable Dumbbells',10,2500,40),
('Yoga Mat Premium',10,900,55);
INSERT INTO product_images (product_id, image_url) VALUES
(1,'iphone14.jpg'),
(2,'samsung_s23.jpg'),
(3,'dell_inspiron.jpg'),
(4,'hp_pavilion.jpg'),
(5,'shirt.jpg'),
(6,'levis_jeans.jpg'),
(7,'kurti.jpg'),
(8,'saree.jpg'),
(9,'sofa.jpg'),
(10,'dining_table.jpg'),
(11,'mixer.jpg'),
(12,'cookware.jpg'),
(13,'harry_potter.jpg'),
(14,'wings_of_fire.jpg'),
(15,'ncert_science.jpg'),
(16,'aptitude_book.jpg'),
(17,'cricket_bat.jpg'),
(18,'cricket_ball.jpg'),
(19,'dumbbells.jpg'),
(20,'yoga_mat.jpg');
INSERT INTO carts (customer_id, created_at) VALUES
(1,'2025-03-01'),
(2,'2025-03-01'),
(3,'2025-03-02'),
(4,'2025-03-02'),
(5,'2025-03-03'),
(6,'2025-03-03'),
(7,'2025-03-04'),
(8,'2025-03-04'),
(9,'2025-03-05'),
(10,'2025-03-05'),
(11,'2025-03-06'),
(12,'2025-03-06'),
(13,'2025-03-07'),
(14,'2025-03-07'),
(15,'2025-03-08'),
(16,'2025-03-08'),
(17,'2025-03-09'),
(18,'2025-03-09'),
(19,'2025-03-10'),
(20,'2025-03-10'),
(21,'2025-03-11'),
(22,'2025-03-11'),
(23,'2025-03-12'),
(24,'2025-03-12'),
(25,'2025-03-13'),
(26,'2025-03-13'),
(27,'2025-03-14'),
(28,'2025-03-14'),
(29,'2025-03-15'),
(30,'2025-03-15'),
(31,'2025-03-16'),
(32,'2025-03-16'),
(33,'2025-03-17'),
(34,'2025-03-17'),
(35,'2025-03-18'),
(36,'2025-03-18'),
(37,'2025-03-19'),
(38,'2025-03-19'),
(39,'2025-03-20'),
(40,'2025-03-20');
INSERT INTO cart_items (cart_id, product_id, quantity) VALUES
(1,1,1),(2,2,1),(3,3,1),(4,4,1),
(5,5,2),(6,6,1),(7,7,2),(8,8,1),
(9,9,1),(10,10,1),
(11,11,1),(12,12,1),
(13,13,1),(14,14,1),
(15,15,1),(16,16,1),
(17,17,1),(18,18,2),
(19,19,1),(20,20,1),
(21,1,1),(22,2,1),
(23,3,1),(24,4,1),
(25,5,2),(26,6,1),
(27,7,1),(28,8,1),
(29,9,1),(30,10,1),
(31,11,1),(32,12,1),
(33,13,1),(34,14,1),
(35,15,1),(36,16,1),
(37,17,1),(38,18,1),
(39,19,1),(40,20,1);
INSERT INTO orders (customer_id, order_date, status) VALUES
(1,'2025-04-01','Delivered'),
(2,'2025-04-01','Pending'),
(3,'2025-04-02','Delivered'),
(4,'2025-04-02','Shipped'),
(5,'2025-04-03','Delivered'),
(6,'2025-04-03','Pending'),
(7,'2025-04-04','Delivered'),
(8,'2025-04-04','Cancelled'),
(9,'2025-04-05','Delivered'),
(10,'2025-04-05','Shipped'),
(11,'2025-04-06','Delivered'),
(12,'2025-04-06','Pending'),
(13,'2025-04-07','Delivered'),
(14,'2025-04-07','Delivered'),
(15,'2025-04-08','Pending'),
(16,'2025-04-08','Delivered'),
(17,'2025-04-09','Shipped'),
(18,'2025-04-09','Delivered'),
(19,'2025-04-10','Delivered'),
(20,'2025-04-10','Pending'),
(21,'2025-04-11','Delivered'),
(22,'2025-04-11','Shipped'),
(23,'2025-04-12','Delivered'),
(24,'2025-04-12','Pending'),
(25,'2025-04-13','Delivered'),
(26,'2025-04-13','Delivered'),
(27,'2025-04-14','Shipped'),
(28,'2025-04-14','Delivered'),
(29,'2025-04-15','Pending'),
(30,'2025-04-15','Delivered'),
(31,'2025-04-16','Delivered'),
(32,'2025-04-16','Shipped'),
(33,'2025-04-17','Delivered'),
(34,'2025-04-17','Pending'),
(35,'2025-04-18','Delivered'),
(36,'2025-04-18','Shipped'),
(37,'2025-04-19','Delivered'),
(38,'2025-04-19','Pending'),
(39,'2025-04-20','Delivered'),
(40,'2025-04-20','Shipped');
INSERT INTO order_items (order_id, product_id, quantity, price) VALUES
(1,1,1,80000),(2,2,1,65000),(3,3,1,55000),(4,4,1,52000),
(5,5,2,799),(6,6,1,1499),(7,7,1,999),(8,8,1,2500),
(9,9,1,20000),(10,10,1,12000),
(11,11,1,3500),(12,12,1,4000),
(13,13,1,1200),(14,14,1,350),
(15,15,1,450),(16,16,1,600),
(17,17,1,1800),(18,18,2,400),
(19,19,1,2500),(20,20,1,900),
(21,1,1,80000),(22,2,1,65000),
(23,3,1,55000),(24,4,1,52000),
(25,5,2,799),(26,6,1,1499),
(27,7,1,999),(28,8,1,2500),
(29,9,1,20000),(30,10,1,12000),
(31,11,1,3500),(32,12,1,4000),
(33,13,1,1200),(34,14,1,350),
(35,15,1,450),(36,16,1,600),
(37,17,1,1800),(38,18,1,400),
(39,19,1,2500),(40,20,1,900);
INSERT INTO payments (order_id, payment_method, payment_status, amount) VALUES
(1,'Card','Success',80000),
(2,'UPI','Success',65000),
(3,'Card','Success',55000),
(4,'UPI','Success',52000),
(5,'UPI','Success',1598),
(6,'Card','Success',1499),
(7,'UPI','Success',999),
(8,'Card','Failed',2500),
(9,'UPI','Success',20000),
(10,'Card','Success',12000),
(11,'UPI','Success',3500),
(12,'Card','Success',4000),
(13,'UPI','Success',1200),
(14,'Card','Success',350),
(15,'UPI','Pending',450),
(16,'Card','Success',600),
(17,'UPI','Success',1800),
(18,'Card','Success',800),
(19,'UPI','Success',2500),
(20,'Card','Pending',900),
(21,'UPI','Success',80000),
(22,'Card','Success',65000),
(23,'UPI','Success',55000),
(24,'Card','Pending',52000),
(25,'UPI','Success',1598),
(26,'Card','Success',1499),
(27,'UPI','Success',999),
(28,'Card','Success',2500),
(29,'UPI','Success',20000),
(30,'Card','Success',12000),
(31,'UPI','Success',3500),
(32,'Card','Success',4000),
(33,'UPI','Success',1200),
(34,'Card','Pending',350),
(35,'UPI','Success',450),
(36,'Card','Success',600),
(37,'UPI','Success',1800),
(38,'Card','Pending',400),
(39,'UPI','Success',2500),
(40,'Card','Success',900);
INSERT INTO reviews (customer_id, product_id, rating, review_text, review_date) VALUES
(1,1,5,'Excellent phone','2025-04-10'),
(2,2,4,'Good performance','2025-04-10'),
(3,3,5,'Very fast laptop','2025-04-11'),
(4,4,4,'Nice product','2025-04-11'),
(5,5,4,'Good shirt','2025-04-12'),
(6,6,5,'Perfect jeans','2025-04-12'),
(7,7,4,'Nice kurti','2025-04-13'),
(8,8,5,'Beautiful saree','2025-04-13'),
(9,9,4,'Strong sofa','2025-04-14'),
(10,10,4,'Good table','2025-04-14'),
(11,11,5,'Useful mixer','2025-04-15'),
(12,12,4,'Good cookware','2025-04-15'),
(13,13,5,'Amazing book','2025-04-16'),
(14,14,4,'Nice story','2025-04-16'),
(15,15,4,'Helpful book','2025-04-17'),
(16,16,5,'Very useful guide','2025-04-17'),
(17,17,5,'Strong bat','2025-04-18'),
(18,18,4,'Good ball','2025-04-18'),
(19,19,5,'Heavy dumbbells','2025-04-19'),
(20,20,4,'Nice mat','2025-04-19'),
(21,1,5,'Excellent again','2025-04-20'),
(22,2,4,'Good phone','2025-04-20'),
(23,3,5,'Great laptop','2025-04-21'),
(24,4,4,'Nice','2025-04-21'),
(25,5,4,'Good quality','2025-04-22'),
(26,6,5,'Perfect fit','2025-04-22'),
(27,7,4,'Nice design','2025-04-23'),
(28,8,5,'Super saree','2025-04-23'),
(29,9,4,'Strong','2025-04-24'),
(30,10,4,'Good','2025-04-24'),
(31,11,5,'Very useful','2025-04-25'),
(32,12,4,'Nice set','2025-04-25'),
(33,13,5,'Loved it','2025-04-26'),
(34,14,4,'Good story','2025-04-26'),
(35,15,4,'Helpful','2025-04-27'),
(36,16,5,'Excellent','2025-04-27'),
(37,17,5,'Strong bat','2025-04-28'),
(38,18,4,'Nice ball','2025-04-28'),
(39,19,5,'Great','2025-04-29'),
(40,20,4,'Good mat','2025-04-29');
INSERT INTO wishlist (customer_id, product_id, added_date) VALUES
(1,2,'2025-04-01'),(2,3,'2025-04-01'),
(3,4,'2025-04-02'),(4,5,'2025-04-02'),
(5,6,'2025-04-03'),(6,7,'2025-04-03'),
(7,8,'2025-04-04'),(8,9,'2025-04-04'),
(9,10,'2025-04-05'),(10,11,'2025-04-05'),
(11,12,'2025-04-06'),(12,13,'2025-04-06'),
(13,14,'2025-04-07'),(14,15,'2025-04-07'),
(15,16,'2025-04-08'),(16,17,'2025-04-08'),
(17,18,'2025-04-09'),(18,19,'2025-04-09'),
(19,20,'2025-04-10'),(20,1,'2025-04-10'),
(21,2,'2025-04-11'),(22,3,'2025-04-11'),
(23,4,'2025-04-12'),(24,5,'2025-04-12'),
(25,6,'2025-04-13'),(26,7,'2025-04-13'),
(27,8,'2025-04-14'),(28,9,'2025-04-14'),
(29,10,'2025-04-15'),(30,11,'2025-04-15'),
(31,12,'2025-04-16'),(32,13,'2025-04-16'),
(33,14,'2025-04-17'),(34,15,'2025-04-17'),
(35,16,'2025-04-18'),(36,17,'2025-04-18'),
(37,18,'2025-04-19'),(38,19,'2025-04-19'),
(39,20,'2025-04-20'),(40,1,'2025-04-20');
INSERT INTO recommendations (customer_id, product_id, reason, score, generated_at) VALUES
(1,1,'Based on purchase history',9.5,'2025-04-01'),
(2,2,'Trending product',9.0,'2025-04-01'),
(3,3,'Frequently viewed',8.8,'2025-04-02'),
(4,4,'Similar users liked',8.7,'2025-04-02'),
(5,5,'Budget match',8.5,'2025-04-03'),
(6,6,'High rating item',9.1,'2025-04-03'),
(7,7,'Recommended fashion',8.4,'2025-04-04'),
(8,8,'Premium choice',9.3,'2025-04-04'),
(9,9,'Home essential',8.6,'2025-04-05'),
(10,10,'Best seller',8.9,'2025-04-05'),
(11,11,'Kitchen favorite',9.0,'2025-04-06'),
(12,12,'Top rated',8.8,'2025-04-06'),
(13,13,'Book lovers pick',9.4,'2025-04-07'),
(14,14,'Highly recommended',8.6,'2025-04-07'),
(15,15,'Study essential',8.7,'2025-04-08'),
(16,16,'Exam topper choice',9.2,'2025-04-08'),
(17,17,'Sports item',9.0,'2025-04-09'),
(18,18,'Cricket fans pick',8.5,'2025-04-09'),
(19,19,'Fitness boost',9.1,'2025-04-10'),
(20,20,'Yoga essential',8.6,'2025-04-10'),
(21,1,'Tech recommendation',9.5,'2025-04-11'),
(22,2,'Popular item',9.0,'2025-04-11'),
(23,3,'Laptop deal',8.8,'2025-04-12'),
(24,4,'Great value',8.7,'2025-04-12'),
(25,5,'Fashion pick',8.5,'2025-04-13'),
(26,6,'Top jeans',9.1,'2025-04-13'),
(27,7,'Stylish wear',8.4,'2025-04-14'),
(28,8,'Elegant choice',9.3,'2025-04-14'),
(29,9,'Furniture deal',8.6,'2025-04-15'),
(30,10,'Home essential',8.9,'2025-04-15'),
(31,11,'Kitchen must-have',9.0,'2025-04-16'),
(32,12,'Cookware deal',8.8,'2025-04-16'),
(33,13,'Best book',9.4,'2025-04-17'),
(34,14,'Reader favorite',8.6,'2025-04-17'),
(35,15,'Study boost',8.7,'2025-04-18'),
(36,16,'Exam guide',9.2,'2025-04-18'),
(37,17,'Sports gear',9.0,'2025-04-19'),
(38,18,'Cricket kit',8.5,'2025-04-19'),
(39,19,'Fitness gear',9.1,'2025-04-20'),
(40,20,'Yoga essentials',8.6,'2025-04-20');
INSERT INTO product_views (customer_id, product_id, viewed_at) VALUES
(1,1,NOW()),(2,2,NOW()),(3,3,NOW()),(4,4,NOW()),
(5,5,NOW()),(6,6,NOW()),(7,7,NOW()),(8,8,NOW()),
(9,9,NOW()),(10,10,NOW()),
(11,11,NOW()),(12,12,NOW()),
(13,13,NOW()),(14,14,NOW()),
(15,15,NOW()),(16,16,NOW()),
(17,17,NOW()),(18,18,NOW()),
(19,19,NOW()),(20,20,NOW()),
(21,1,NOW()),(22,2,NOW()),
(23,3,NOW()),(24,4,NOW()),
(25,5,NOW()),(26,6,NOW()),
(27,7,NOW()),(28,8,NOW()),
(29,9,NOW()),(30,10,NOW()),
(31,11,NOW()),(32,12,NOW()),
(33,13,NOW()),(34,14,NOW()),
(35,15,NOW()),(36,16,NOW()),
(37,17,NOW()),(38,18,NOW()),
(39,19,NOW()),(40,20,NOW());
-- Basic level
-- 1. Display all customer details
SELECT * FROM customers;
---2. Display only customer names and emails
SELECT name, email
FROM customers;
---3. Find customers who registered after 2025-01-15
SELECT *
FROM customers
WHERE created_at > '2025-01-15';
---4. Display all products
SELECT *
FROM products;
---5. Find products costing more than ₹5000
SELECT *
FROM products
WHERE price > 5000;
---6. Find products with stock less than 10
SELECT *
FROM products
WHERE stock < 10;
---7. Display all categories
SELECT *
FROM categories;
---8. Find customers whose names start with 'A'
SELECT *
FROM customers
WHERE name LIKE 'A%';
--9. Find customers whose names end with 'a'
SELECT *
FROM customers
WHERE name LIKE '%a';
---10. Display all delivered orders
SELECT *
FROM orders
WHERE status = 'Delivered';
--11. Display all pending orders
SELECT *
FROM orders
WHERE status = 'Pending';
--12. Find products priced between ₹1000 and ₹5000
SELECT *
FROM products
WHERE price BETWEEN 1000 AND 5000;
---13. Display all reviews with rating 5
SELECT *
FROM reviews
WHERE rating = 5;
--14. Find all payments made through UPI
SELECT *
FROM payments
WHERE payment_method = 'UPI';
--15. Display distinct payment methods
SELECT DISTINCT payment_method
FROM payments;
---16.Count total number of customers
SELECT COUNT(*) AS total_customers
FROM customers;
---17.Count total number of products
SELECT COUNT(*) AS total_products
FROM products;
---18.Show the 5 most expensive products
SELECT *
FROM products
ORDER BY price DESC
LIMIT 5;
---19.Show the 5 cheapest products
SELECT *
FROM products
ORDER BY price ASC
LIMIT 5;
----20.Display products sorted by price in descending order
SELECT *
FROM products
ORDER BY price DESC;

----intermediate level
---1. Total Orders by Each Customer
SELECT customer_id, COUNT(*) AS total_orders
FROM orders
GROUP BY customer_id;
---2.Customers with More Than 1 Order
SELECT customer_id, COUNT(*) AS total_orders
FROM orders
GROUP BY customer_id
HAVING COUNT(*) > 1;
---3.Total Revenue Generated
SELECT SUM(amount) AS total_revenue
FROM payments
WHERE payment_status = 'Success';
---4.Average Product Price
SELECT AVG(price) AS avg_price
FROM products;
--5.Highest Priced Product
SELECT *
FROM products
WHERE price = (SELECT MAX(price) FROM products);
---6.Lowest Priced Product
SELECT *
FROM products
WHERE price = (SELECT MIN(price) FROM products);
--7.Total Products in Each Category
SELECT c.category_name,
       COUNT(p.product_id) AS total_products
FROM categories c
JOIN subcategories s
ON c.category_id = s.category_id
JOIN products p
ON s.subcategory_id = p.subcategory_id
GROUP BY c.category_name;
--8.Average Rating of Each Product
SELECT product_id,
       AVG(rating) AS avg_rating
FROM reviews
GROUP BY product_id;
----9.Products with Average Rating Above 4
SELECT product_id,
       AVG(rating) AS avg_rating
FROM reviews
GROUP BY product_id
HAVING AVG(rating) > 4;
---10.Total Amount Spent by Each Customer
SELECT o.customer_id,
       SUM(p.amount) AS total_spent
FROM orders o
JOIN payments p
ON o.order_id = p.order_id
WHERE p.payment_status = 'Success'
GROUP BY o.customer_id;
--11.Count Orders by Status
SELECT status,
       COUNT(*) AS total_orders
FROM orders
GROUP BY status;
---12.Top 5 Customers by Spending
 SELECT o.customer_id,
       SUM(p.amount) AS total_spent
FROM orders o
JOIN payments p
ON o.order_id = p.order_id
GROUP BY o.customer_id
ORDER BY total_spent DESC
LIMIT 5;
---13.Total Wishlist Items per Customer
SELECT customer_id,
       COUNT(*) AS wishlist_count
FROM wishlist
GROUP BY customer_id;
---14.Most Viewed Products
SELECT product_id,
       COUNT(*) AS views
FROM product_views
GROUP BY product_id
ORDER BY views DESC;
---15.Products Never Reviewed
SELECT product_id, product_name
FROM products
WHERE product_id NOT IN
(
SELECT DISTINCT product_id
FROM reviews
);
---16.Customers Who Never Ordered
SELECT customer_id, name
FROM customers
WHERE customer_id NOT IN
(
SELECT customer_id
FROM orders
);
---17.Total Quantity Sold Per Product
SELECT product_id,
       SUM(quantity) AS total_sold
FROM order_items
GROUP BY product_id;
---18.Best Selling Product
SELECT product_id,
       SUM(quantity) AS total_sold
FROM order_items
GROUP BY product_id
ORDER BY total_sold DESC
LIMIT 1;
---19.Average Order Value
SELECT AVG(amount) AS avg_order_value
FROM payments
WHERE payment_status = 'Success';
--20.Customers with Highest Number of Reviews
SELECT customer_id,
       COUNT(*) AS total_reviews
FROM reviews
GROUP BY customer_id
ORDER BY total_reviews DESC;
----Advanced
---1. Stored Procedure: Get Orders of a Customer
DELIMITER //

CREATE PROCEDURE GetCustomerOrders(
    IN p_customer_id INT
)
BEGIN
    SELECT *
    FROM orders
    WHERE customer_id = p_customer_id;
END //

DELIMITER ;
---2.Stored Procedure: Total Amount Spent by a Customer
DELIMITER //

CREATE PROCEDURE CustomerTotalSpent(
    IN p_customer_id INT
)
BEGIN
    SELECT c.name,
           SUM(p.amount) AS total_spent
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    JOIN payments p
        ON o.order_id = p.order_id
    WHERE c.customer_id = p_customer_id
      AND p.payment_status = 'Success'
    GROUP BY c.name;
END //

DELIMITER ;
---3.Trigger: Reduce Product Stock After Order
DELIMITER //

CREATE TRIGGER update_stock
AFTER INSERT
ON order_items
FOR EACH ROW
BEGIN
    UPDATE products
    SET stock = stock - NEW.quantity
    WHERE product_id = NEW.product_id;
END //

DELIMITER ;
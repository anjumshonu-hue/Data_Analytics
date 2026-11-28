CREATE TABLE orders (
    order_id      INT PRIMARY KEY,
    cust_id       VARCHAR(20),
    product_id    INT,
    order_date    DATE,
    quantity      INT,
    total_amount  NUMERIC(10, 2)
);

select * from orders;
INSERT INTO orders (order_id, cust_id, product_id, order_date, quantity, total_amount) VALUES
(1001, 'aara-1041', 101,  '2026-01-05', 1,  85.00),
(1002, 'priy-1042', 102,  '2026-01-06', 2,  90.00),
(1003, 'aara-1041', 103,  '2026-01-08', 1,  25.00),
(1004, 'roha-1043', 101,  '2026-01-10', 1,  85.00),
(1005, 'anan-1044', 104,  '2026-01-12', 3,  45.00),
(1006, 'vikr-1045', 105,  '2026-01-15', 1,  50.00),
(1007, NULL,        101,  '2026-01-16', 1,  85.00),  -- Guest checkout
(1008, 'priy-1042', 103,  '2026-01-18', 2,  50.00),
(1009, 'neha-1046', 106,  '2026-01-20', 1,  60.00),
(1010, 'rahu-1047', 102,  '2026-01-22', 1,  45.00),
(1011, 'sneh-1048', 104,  '2026-01-24', 2,  30.00),
(1012, 'aara-1041', NULL, '2026-01-25', 1,  40.00),  -- Custom item (NULL product)
(1013, 'roha-1043', 106,  '2026-01-28', 1,  60.00),
(1014, 'anan-1044', 101,  '2026-02-01', 1,  85.00),
(1015, 'priy-1042', 105,  '2026-02-03', 1,  50.00),
(1016, 'vika-9999', 102,  '2026-02-05', 1,  45.00),  -- Orphan customer record
(1017, 'vikr-1045', 103,  '2026-02-07', 4, 100.00),
(1018, 'rahu-1047', 104,  '2026-02-10', 1,  15.00),
(1019, 'sneh-1048', 999,  '2026-02-12', 1, 200.00),  -- Orphan product record
(1020, 'neha-1046', 101,  '2026-02-14', 1,  85.00),
(1021, NULL,        103,  '2026-02-15', 2,  50.00),  -- Guest checkout
(1022, 'aara-1041', 102,  '2026-02-18', 1,  45.00),
(1023, 'roha-1043', 105,  '2026-02-20', 2, 100.00),
(1024, 'anan-1044', NULL, '2026-02-22', 1,  75.00),  -- Custom item (NULL product)
(1025, 'priy-1042', 106,  '2026-02-25', 1,  60.00);

select * from orders;
-----------------------------------------------------------------------------------------------------
CREATE TABLE products (
    product_id    INT PRIMARY KEY,
    product_name  VARCHAR(100),
    category      VARCHAR(50),
    unit_price    NUMERIC(10, 2)
);
INSERT INTO products (product_id, product_name, category, unit_price) VALUES
(101, 'Mechanical Keyboard', 'Electronics ', 85.00),  -- trailing space in category
(102, ' Ergonomic Mouse ',   'Electronics',  45.00),  -- spaces in name
(103, 'Desk Mat',            'Accessories',  25.00),
(104, 'USB-C Cable',         ' Accessories', 15.00),  -- leading space in category
(105, 'Monitor Stand',       NULL,           50.00),  -- NULL category
(106, 'Webcam 1080p',        'Electronics',  60.00),
(107, 'Noise-Cancelling Mic','Audio',       120.00),  -- never purchased
(108, 'Stream Deck',         'Electronics', 150.00);  -- never purchased

select * from products;
---------------------------------------------------------------------------------------------------------------
CREATE TABLE customers (
    cust_id       VARCHAR(20) PRIMARY KEY,
    customer_name VARCHAR(100),
    email         VARCHAR(120),
    city          VARCHAR(50),
    tier          VARCHAR(20)
);
INSERT INTO customers (cust_id, customer_name, email, city, tier) VALUES
('aara-1041', 'Aarav Sharma',     'aarav.sharma@gmail.com',    'Mumbai',      'Gold'),
('priy-1042', ' Priya Patel ',    ' priya.p@techcorp.in ',     'Bengaluru',   'Platinum'),  -- spaces in name, email
('roha-1043', 'Rohan Iyer',       'rohan.iyer@outlook.com',    ' Chennai ',   'Silver'),    -- spaces in city
('anan-1044', 'Ananya Gupta',     'ananya.g@startup.io',       'Delhi',       'Gold'),
('vikr-1045', 'Vikram Malhotra',  'vikram.m@domain.com',       NULL,          'Bronze'),    -- NULL city
('neha-1046', 'Neha Verma',       NULL,                        'Hyderabad',   NULL),        -- NULL email & tier
('rahu-1047', ' Rahul Sen',       ' rahul.sen@freemail.com',   'Kolkata',     'Silver'),    -- leading space in name & email
('sneh-1048', 'Sneha Nair',       'sneha.nair@corp.com',       'Pune',        'Gold'),
('devp-1049', 'Dev Patel',        'dev.patel@webmail.org',     'Ahmedabad',   'Bronze');    -- Dormant customer (0 orders)

-------------------------------------------------------------------------------------------------------------------------------------
CREATE TABLE class_room (
    S_Name         VARCHAR(50),
    Class_Rep      VARCHAR(50),
    Grade          VARCHAR(4),
    Roll_Num       INTEGER PRIMARY KEY,
    Gender         CHAR(1),
    Course         VARCHAR(10) NOT NULL,
    Address        VARCHAR(100),
    Admission_Year DATE NOT NULL
);
INSERT INTO class_room (S_Name, Class_Rep, Grade, Roll_Num, Gender, Course, Address, Admission_Year) VALUES
('Arjun Mehta', 'Yes', 'A+', 101, 'M', 'CS101', '123 Metro St, Hyderabad', '2024-06-15'),
('Priya Sharma', 'No', 'A', 102, 'F', 'EC202', NULL, '2024-06-15'), -- Missing Address
('Rohan Das', NULL, 'B+', 103, 'M', 'ME101', '45 Park Ave, Mumbai', '2023-08-10'), -- Missing Class_Rep flag
('Aanya Iyer', 'No', NULL, 104, 'F', 'CS101', '89 Lake View, Chennai', '2024-06-15'), -- Missing Grade
('Kabir Singh', 'No', 'A', 105, NULL, 'EE301', '12 Green Rd, Delhi', '2025-01-20'), -- Missing Gender
(NULL, 'No', 'B', 106, 'M', 'CS101', '56 Hill Top, Bangalore', '2024-06-15'), -- Missing Student Name
('Meera Nair', 'No', 'A+', 107, 'F', 'EC202', NULL, '2024-06-15'), -- Missing Address
('Vikram Malhotra', NULL, NULL, 108, 'M', 'ME101', '77 Pine Woods, Pune', '2023-08-10'), -- Missing Class_Rep and Grade
('Sneha Reddy', 'No', 'A', 109, 'F', 'EE301', '23 Orchard Ln, Hyderabad', '2025-01-20'),
('Amit Patel', 'No', 'B+', 110, 'M', 'CS101', NULL, '2024-06-15'); -- Missing Address

select * 
from class_room
where roll_num = 101;

INSERT INTO class_room
(s_name, class_rep, grade, roll_num, gender, course, address, admission_year)
VALUES
('Arjun Mehta', 'Yes', 'A+', 101, 'M', 'CS101',
 '123 Metro St, Hyderabad', '2024-06-15');

SELECT *
FROM class_room
ORDER BY roll_num ASC;

SELECT *
FROM class_room

select * from class_room



select * from customers;
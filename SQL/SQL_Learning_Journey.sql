| sale_id | customer_name | city | product | category | quantity | price | sales_amount |
|---:|---|---|---|---|---:|---:|---:|
| 1 | Rahul | Hyderabad | Laptop | Electronics | 2 | 50000 | 100000 |
| 2 | Priya | Hyderabad | Mouse | Electronics | 5 | 1000 | 5000 |
| 3 | Arjun | Bangalore | Laptop | Electronics | 1 | 50000 | 50000 |
| 4 | Sneha | Chennai | Keyboard | Electronics | 3 | 2000 | 6000 |
| 5 | Kiran | Hyderabad | Chair | Furniture | 4 | 5000 | 20000 |
| 6 | Anjali | Bangalore | Desk | Furniture | 2 | 10000 | 20000 |
| 7 | Ravi | Chennai | Laptop | Electronics | 2 | 50000 | 100000 |
| 8 | Meena | Hyderabad | Desk | Furniture | 3 | 10000 | 30000 |
| 9 | Suresh | Bangalore | Mouse | Electronics | 10 | 1000 | 10000 |
| 10 | Divya | Chennai | Chair | Furniture | 5 | 5000 | 25000 |
| 11 | Naveen | Hyderabad | Laptop | Electronics | 1 | 50000 | 50000 |
| 12 | Pooja | Bangalore | Chair | Furniture | 3 | 5000 | 15000 |
| 13 | Ajay | Chennai | Mouse | Electronics | 8 | 1000 | 8000 |
| 14 | Swathi | Hyderabad | Keyboard | Electronics | 4 | 2000 | 8000 |
| 15 | Manoj | Bangalore | Desk | Furniture | 4 | 10000 | 40000 |

CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50),
    product VARCHAR(50),
    category VARCHAR(50),
    quantity INT,
    price NUMERIC(10,2),
    sales_amount NUMERIC(12,2)
);

INSERT INTO sales
(sale_id, customer_name, city, product, category,
 quantity, price, sales_amount)
VALUES
(1, 'Rahul', 'Hyderabad', 'Laptop', 'Electronics', 2, 50000, 100000),
(2, 'Priya', 'Hyderabad', 'Mouse', 'Electronics', 5, 1000, 5000),
(3, 'Arjun', 'Bangalore', 'Laptop', 'Electronics', 1, 50000, 50000),
(4, 'Sneha', 'Chennai', 'Keyboard', 'Electronics', 3, 2000, 6000),
(5, 'Kiran', 'Hyderabad', 'Chair', 'Furniture', 4, 5000, 20000),
(6, 'Anjali', 'Bangalore', 'Desk', 'Furniture', 2, 10000, 20000),
(7, 'Ravi', 'Chennai', 'Laptop', 'Electronics', 2, 50000, 100000),
(8, 'Meena', 'Hyderabad', 'Desk', 'Furniture', 3, 10000, 30000),
(9, 'Suresh', 'Bangalore', 'Mouse', 'Electronics', 10, 1000, 10000),
(10, 'Divya', 'Chennai', 'Chair', 'Furniture', 5, 5000, 25000),
(11, 'Naveen', 'Hyderabad', 'Laptop', 'Electronics', 1, 50000, 50000),
(12, 'Pooja', 'Bangalore', 'Chair', 'Furniture', 3, 5000, 15000),
(13, 'Ajay', 'Chennai', 'Mouse', 'Electronics', 8, 1000, 8000),
(14, 'Swathi', 'Hyderabad', 'Keyboard', 'Electronics', 4, 2000, 8000),
(15, 'Manoj', 'Bangalore', 'Desk', 'Furniture', 4, 10000, 40000);

select * from sales;
select * from sales;

-- PART 1 -- WHERE --
-- 1Q-Display all sales from Hyderabad? 
Select *
from sales 
where city = 'Hyderabad';

-- 2Q-Display all sales where the product is Laptop? 
select *
from sales 
where product = 'Laptop';

-- 3Q-Display all sales where sales_amount is greater than rs20000?
select * 
from sales 
where sales_amount > 20000;

-- 4Q-Display all sales from Bangalore where the sales amount is greater than 15000rs?
select *
from sales 
where city = 'Bangalore'
and sales_amount > 15000;

-- 5Q-Display all Electronics sales?
select *
from sales
where category = 'Electronics';

-- 6Q-Display all sales where quantity is greater than 3?
select * 
from sales
where quantity > 3;

-- 7Q-Display all Furinture sales from Hyderabad?
select * 
from sales 
where category = 'Furniture'
and city = 'Hyderabad';

-- PART 2 -- GROUP BY --
-- SUMMARIZING THE DATA --

-- 8Q-Find the sales amount for each city?
select city, sum(sales_amount)
from sales 
group by city;

-- 9Q-Find the total sales for each product?
select product, sum(sales_amount)
from sales 
group by product;

-- 10Q-Find the total quantity sold for each product?
select product, sum(quantity)
as total_quantity
from sales
group by product;

-- 11Q-Find the number of sales transactions in each city? -- COUNT --
select city, count(sales_amount)
from sales 
group by city;

-- 12Q-Find the average sales amount for each city? -- AVG --
select city, avg(sales_amount)
from sales
group by city;

-- 13Q-Find the total sales for each category?
select category, sum(sales_amount)
from sales
group by category;

-- 14Q-Find the highest sales amount for each product? -- MAX --
select product, max(sales_amount)
from sales
group by product;

-- 15Q-Find the lowest sales amount for each city?
select city, max(sales_amount)
from sales
group by city;

-- PART 3 -- WHERE + GROUP BY --
-- COMBINE FILTERING AND GROUPING --

-- 16Q-Find the total sales for each city, but consider only sales greater than 10000rs?
select city, sum(sales_amount)
from sales
where sales_amount > 10000
group by city;

-- 17Q-Find the total sales for each city only for the Electronics category?
select city, sum(sales_amount)
from sales
where category = 'Electronics'
group by city;

-- 18Q-Find the total quantity sold for each product where the category is electronics?
select product, sum(quantity)
as total_quantity
from sales 
where category = 'Electronics'
group by product;

-- 19Q-Find the total sales for each city where the quantity sold is at least 3?
select city, sum(sales_amount)
from sales 
where quantity = 3
group by city;

-- 20Q-Find the average sales amount for each city considering only Furniture sales?
select city, avg(sales_amount)
from sales 
where category = 'Furniture'
group by city;



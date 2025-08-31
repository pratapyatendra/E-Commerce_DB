create table customers(
customer_id int primary key,
first_name varchar2(200),
last_name varchar2(200),
email varchar2(200),
phone number,
city varchar2(200),
country varchar2(200),
created_at date
);

select * from customers;
-------------------------------------------------------
create table products(
product_id int primary key,
product_name varchar2(200),
category varchar2(200),
price number,
stock_qty number
);

select * from products;

-------------------------------------------------------
create table orders(
order_id int primary key,
customer_id int REFERENCES customers(customer_id),
product_id int REFERENCES products(product_id),
order_date date,
quantity number,
status varchar2(50)
);

select * from orders;

--------------------------------------------------------
create table payments(
payment_id int primary key,
order_id int REFERENCES orders(order_id),
amount number,
payment_date date,
method varchar2(50)
);

select * from payments;

---------------------------------------------------------

-- 1. Joins & Aggregations

--List all customers who have never placed an order.
select (c.first_name || c.last_name)as Fullname from customers c join orders o on c.customer_id=o.customer_id
where o.order_id is null;

select * from customers;
select * from orders;

--Show the total number of orders placed per country.
select c.country,count(o.order_id) as total_orders from customers c join orders o on c.customer_id=o.customer_id 
group by c.country order by total_orders desc;

-- Find the top 3 customers who spent the most money.

-- Which product category generated the highest revenue?

-- Get a list of customers who ordered more than one distinct product.

-- 2. Subqueries

Find customers who spent more than the average spending of all customers.

Get the product(s) with the highest unit price.

Find orders where the payment amount does not match the product price × quantity (data quality check).

Find all customers whose first purchase was made in 2022.

Get customers who placed an order but have no payment record.

3. Window Functions

Rank customers by total spending (use RANK() or DENSE_RANK()).

For each product, find the top 2 customers who bought it the most.

Show monthly sales revenue and also the running total of revenue month by month.

Find the percentage contribution of each product to total sales.

For each country, rank products by sales volume.

4. Common Table Expressions (CTEs)

Using a CTE, find repeat customers (placed more than 1 order).

Write a CTE that calculates total sales per product, then another CTE that ranks products by sales.

Find the average order value (AOV) per customer and then show only customers whose AOV > 200.

Use a recursive CTE to generate a date series (e.g., every day between min and max order date) and join with orders to find days with zero sales.

Build a CTE to calculate monthly revenue per customer.

5. Analytical / Complex Queries

Find the most profitable product (revenue ? stock cost if you assume each product’s stock cost = 50% of price).

Show the customer with the earliest order date in each country.

Find the product that is most frequently purchased together with Laptop.

Calculate customer lifetime value (CLV) as the total payments of each customer.

Find churned customers: those who placed an order last year but none this year.

6. Procedures & Triggers

Write a stored procedure that takes a customer_id and returns their total spend + number of orders.

Create a trigger that automatically reduces stock_qty in products when a new order is inserted.

Write a procedure to generate an invoice (order_id, customer info, product info, amount, payment method).

Build a trigger that prevents inserting an order if stock_qty is less than the ordered quantity.

Write a procedure to find the top N customers by spend (input: N).

7. Performance & Tuning

Create indexes on the most queried columns (customer_id, product_id, order_date) and explain how performance improves.

Compare query performance with and without EXISTS vs IN in subqueries.

Write a query that returns the execution plan and explain how Oracle chooses joins.












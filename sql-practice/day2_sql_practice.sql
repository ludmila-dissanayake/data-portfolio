--Day 1--

--Q1 All customers with their city--
SELECT first_name, last_name, city 
FROM  CUSTOMERS;

--Q2 Auckland customers, oldest sign-up first--
SELECT first_name, city
FROM CUSTOMERS
WHERE city = 'Auckland'
ORDER BY signup_date;

--Q3 3 most expensive products--
SELECT product_id, product_name, category, price 
FROM PRODUCTS
WHERE price > 40
ORDER BY price DESC; 

--Q4 3 cheapest products--
SELECT product_id, product_name,category, price
FROM PRODUCTS
ORDER BY price 
LIMIT 3;

--Q5 Number of orders per status--
SELECT status, 
COUNT (*)AS order_count
FROM ORDERS
GROUP BY status;

--Q6 Number of customers in each city--
SELECT city,
COUNT (*) AS city_count
FROM CUSTOMERS
GROUP BY city;

SELECT COALESCE(city, 'Unknown') AS city,
       COUNT(*) AS city_count
FROM customers
GROUP BY COALESCE(city, 'Unknown');

--Q7: Which categories have an average price over $50--
SELECT ROUND(AVG(price), 2) AS avg_price, category
FROM PRODUCTS 
GROUP BY category
HAVING AVG(price) > 50
ORDER BY category;

--Q7a: How many products are in each category?--
SELECT category,
COUNT (*)AS product_count
FROM PRODUCTS
GROUP BY category
HAVING COUNT(*) > 1
ORDER BY category;

--Q7b: Which cities have more than 1 customer?--
SELECT city,
COUNT (*) AS customer_count
FROM CUSTOMERS
GROUP BY city
HAVING COUNT (*)>1
ORDER BY city;

--Q7c: Which order statuses have fewer than 3 orders?--
SELECT status,
COUNT (*) AS orders_count
FROM ORDERS
GROUP BY status
HAVING COUNT (*) < 3
ORDER BY status;

--Q7d:Which customers (customer_id) have placed more than 1 order?--
SELECT customer_id,
COUNT (*) AS orders_count
FROM ORDERS
GROUP BY customer_id
HAVING COUNT (*)> 1
ORDER BY orders_count DESC, customer_id;

--Q7e: for each category, show the lowest and most expensive price. 
--Only include categories where the most expensive item costs over $40.
SELECT MIN(PRICE) AS min_price, MAX(PRICE) AS max_price,category
FROM PRODUCTS
GROUP BY category
HAVING MAX(price)>40 
ORDER BY max_price,min_price;

--Q7F:Which categories have a cheapest item under $40?--
SELECT MIN(PRICE) AS min_price, MAX(PRICE) AS max_price,category
FROM PRODUCTS
GROUP BY category
HAVING MIN(price)<40 
ORDER BY max_price,min_price;


--Day2--

--Q7g: which products (product_id) 
--sold a total quantity over 3? Show the total, highest first
SELECT  product_id,
SUM(quantity)AS total_quantity
FROM ORDER_ITEMS
GROUP BY product_id
HAVING SUM(quantity) > 3 
ORDER BY total_quantity DESC, product_id;

--Q7h: using order_items, how many items in total are 
--in each order? Show only orders with more than 3 items, biggest first.
SELECT order_id,
SUM (quantity) AS total_item
FROM ORDER_ITEMS
GROUP BY order_id
HAVING SUM (quantity)> 3
ORDER BY total_item DESC, order_id;

--Q7h: Using orders, show each customer's first and latest
--order date. Only include customers with more than 1 order.
SELECT MIN(order_date)AS first_order,MAX(order_date)AS latest_order, customer_id
FROM ORDERS
GROUP BY customer_id
HAVING COUNT(*)>1
ORDER BY first_order,latest_order;

--Q7i: using orders, for each status, show the earliest and latest
--order date and the number of orders. Only include statuses with more than 1 order.
SELECT status, MIN(order_date)AS earliest_order, MAX(order_date)AS latest_order,
COUNT(*)AS total_orders
FROM ORDERS
GROUP BY status
HAVING COUNT(*)>1
ORDER BY earliest_order;


SELECT order_id,
       COUNT(*)      AS lines_on_receipt,
       SUM(quantity) AS items_in_bag
FROM order_items
GROUP BY order_id
ORDER BY order_id;

---Q7j: Using customers, for each city, show the first and most 
--recent sign-up date. Only include cities with more than 1 customer.
SELECT city, MIN(signup_date)AS first_signup,MAX(signup_date)AS recent_signup
FROM Customers
GROUP BY city
Having COUNT(*)>1
ORDER BY first_signup,recent_signup

---------------------------------	Joins --------------------------













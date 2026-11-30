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






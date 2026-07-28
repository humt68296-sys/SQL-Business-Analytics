-- Q1. Customer Distribution

-- Display the number of customers in each state.

SELECT customer_state , COUNT(*) FROM customers GROUP BY customer_state;

-- Q2. Customer Cities

-- Display the top 10 cities with the highest number of customers.

SELECT customer_city , COUNT(*) as Total_customers 
FROM customers GROUP BY customer_city ORDER BY Total_customers DESC LIMIT 10; 

-- Q3. Repeat Customers

-- Find customers who have placed more than one order.

SELECT c.customer_unique_id AS customer_uniqid , 
COUNT(o.order_id) AS Total_order FROM customers c 
JOIN orders o ON c.customer_id=o.customer_id 
GROUP BY c.customer_unique_id HAVING Total_order>1;

-- Q4. Customer Order Count

-- Display the total number of orders placed by each customer.

SELECT c.customer_unique_id AS customer_uniqid , 
COUNT(o.order_id) AS Total_orders 
FROM customers c JOIN orders o ON c.customer_id=o.customer_id 
GROUP BY c.customer_unique_id;

-- Q5. Top Customers

-- Find the top 10 customers who have placed the most orders.

SELECT c.customer_unique_id AS customer_uniqid , 
COUNT(o.order_id) AS Total_orders FROM customers c 
JOIN orders o ON c.customer_id=o.customer_id 
GROUP BY c.customer_unique_id 
ORDER BY Total_orders DESC LIMIT 10 ;

-- Q6. Average Orders

-- Find the average number of orders per customer.

SELECT AVG(Total_orders) AS order_per_customer 
FROM (SELECT c.customer_unique_id AS customer_uniqid , 
COUNT(o.order_id) AS Total_orders FROM customers c 
JOIN orders o ON c.customer_id=o.customer_id 
GROUP BY c.customer_unique_id ) as customer_orders;

-- Q7. Customers Without Reviews

-- Find customers whose orders do not have any review.

SELECT c.customer_unique_id AS customer_uniqid , o.order_id 
FROM customers c JOIN orders o ON c.customer_id=o.customer_id 
LEFT JOIN order_reviews r ON o.order_id=r.order_id WHERE r.review_id IS NULL ;

-- Q8. Customer Purchase Timeline

-- Find the first purchase date for every customer. 

SELECT c.customer_unique_id AS customer_uniqid , 
MIN(o.order_purchase_timestamp) AS first_purchase_date 
FROM customers c JOIN orders o ON c.customer_id=o.customer_id 
GROUP BY c.customer_unique_id;

-- Q9. Active Customer States

-- Find the top 5 states with the highest number of completed (delivered) orders

SELECT c.customer_state , COUNT(*) AS delivered_orders FROM customers c
JOIN orders o ON c.customer_id = o.customer_id WHERE o.order_status = 'delivered'
GROUP BY c.customer_state ORDER BY delivered_orders DESC LIMIT 5;

-- Q10. Customer Spending (First Revenue Question)

-- Calculate the total amount spent by each customer and display the top 10 highest-spending customers.

SELECT c.customer_unique_id as customer_uniqid , 
sum(i.price) as price_per_customer FROM customers c 
JOIN orders o ON c.customer_id=o.customer_id JOIN order_items i ON o.order_id=i.order_id 
GROUP BY c.customer_unique_id 
ORDER BY price_per_customer DESC LIMIT 10;
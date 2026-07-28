/*
===========================================================
Project : Olist E-Commerce Analytics
File    : 01_eda.sql
Author  : RAHUL SINGH TOMAR
Purpose : Exploratory Data Analysis (EDA)
===========================================================

Description:
This file contains exploratory SQL queries to understand
the structure, quality, and distribution of the Olist
e-commerce dataset before performing business analysis.
===========================================================
*/


-- Q1. Count the total number of orders in the dataset.

SELECT COUNT(*) FROM ORDERS ;

-- Q2.	Find the top 10 customer states with the highest number of customers.

SELECT CUSTOMER_STATE , COUNT(*) AS TOTAL_CUSTOMERS FROM CUSTOMERS GROUP BY CUSTOMER_STATE ORDER BY TOTAL_CUSTOMERS DESC LIMIT 10;

-- Q3. Find the earliest and latest order purchase dates.

SELECT MAX(ORDER_PURCHASE_TIMESTAMP) AS LATEST , MIN(ORDER_PURCHASE_TIMESTAMP) AS EARLIEST FROM ORDERS;

-- Q4. Count how many orders belong to each order status.

SELECT ORDER_STATUS , COUNT(*) AS ORDER_NO FROM ORDERS GROUP BY ORDER_STATUS;

-- Q5. Find the total number of unique product categories.

SELECT COUNT(DISTINCT PRODUCT_CATEGORY_NAME) FROM PRODUCTS;

-- Q6. Find the average product weight.

SELECT AVG(PRODUCT_WEIGHT_G) AS AVG_PROD_WEIGHT FROM PRODUCTS;

-- Q7. Find the average review score rounded to two decimal places.

SELECT ROUND(AVG(REVIEW_SCORE),2) AS AVG_REV_SCORE FROM ORDER_REVIEWS ;

-- Q8. List all available payment types.

SELECT PAYMENT_TYPE FROM ORDER_PAYMENTS GROUP BY PAYMENT_TYPE;

-- Q9. Find the top 10 most expensive products sold based on their selling price.

SELECT PRODUCTS.PRODUCT_CATEGORY_NAME AS CATEGORY , 
PRODUCTS.PRODUCT_ID AS PRODUCTID, ORDER_ITEMS.PRICE AS SELLING_PRICE 
FROM PRODUCTS JOIN ORDER_ITEMS ON ORDER_ITEMS.PRODUCT_ID=PRODUCTS.PRODUCT_ID 
ORDER BY SELLING_PRICE DESC LIMIT 10;

-- Q10. Find how many products do not have a product category assigned.

SELECT COUNT(*) FROM PRODUCTS WHERE PRODUCT_CATEGORY_NAME IS NULL;
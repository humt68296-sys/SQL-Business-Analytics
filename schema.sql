CREATE DATABASE ecommerce_analytics;
USE ecommerce_analytics;

-- Customers Table
-- Stores customer demographic information

create table customers(
      customer_id VARCHAR(50) primary key ,
      customer_unique_id VARCHAR(50) unique not null,
      customer_zip_code_prefix int not null,
      customer_city VARCHAR(50) not null,
      customer_state VARCHAR(2) not NULL
      );
create table orders(
      order_id VARCHAR(50) PRIMARY KEY,
      customer_id VARCHAR(50) not null,
      order_status VARCHAR(20) not null,
      order_purchase_timestamp Datetime not null,
      order_approved_at Datetime ,
      order_delivered_carrier_date Datetime  ,
      order_delivered_customer_date Datetime ,
      order_estimated_delivery_date Datetime  ,
      FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
      );
create table products(
      product_id VARCHAR(50) PRIMARY KEY,
      product_category_name VARCHAR(50) not NULL,
      product_name_lenght int ,
      product_description_length int ,
      product_photos_qty int ,
      product_weight_g int not null ,
      product_length_cm int not null ,
      product_height_cm int not null ,
      product_width_cm int not null 
      );
create table sellers(
      seller_id varchar(50) PRIMARY KEY,
      seller_zip_code_prefix int not null , 
      seller_city varchar(50) not null , 
      seller_state varchar(2) not null 
      );
create table order_items(
      order_id VARCHAR(50) not null,
      order_item_id int not null,
      product_id VARCHAR(50) not null,
      seller_id VARCHAR(50) not null,
      shipping_limit_date DATEtime not null ,
      price DECIMAL(10,2) not null check (price >= 0), 
      freight_value decimal(10,2) not null check (freight_value >= 0) ,
      PRIMARY KEY(order_id, order_item_id),
      foreign key (order_id) REFERENCES orders(order_id) ,
      FOREIGN KEY (product_id) REFERENCES products(product_id) ,
      FOREIGN KEY (seller_id) REFERENCES sellers(seller_id)
      
      );
create table order_payments(
      order_id varchar(50) not null ,
      payment_sequential int,
      payment_type varchar(20) not null,
      payment_installments int not null,
      payment_value decimal(10,2) not null,
      PRIMARY KEY(order_id, payment_sequential),
      FOREIGN KEY (order_id) REFERENCES orders(order_id)
      );
create table order_reviews(
      review_id varchar(50) PRIMARY key ,
      order_id varchar(50) not null,
      review_score tinyint not null CHECK (review_score BETWEEN 1 AND 5) ,
      review_comment_title TEXT ,
      review_comment_message TEXT,
      review_creation_date datetime,
      review_answer_timestamp datetime ,
      FOREIGN KEY (order_id) REFERENCES orders(order_id)
      );
create table geolocation(
      geolocation_zip_code_prefix int not null,
      geolocation_lat DECIMAL(11,8),
      geolocation_lng DECIMAL(11,8),
      geolocation_city varchar(50) not null ,
      geolocation_state varchar(2) not null 
      );
create table category_name_translation(
      product_category_name varchar(50) PRIMARY key  ,
      product_category_name_english varchar(50) UNIQUE not null
      );




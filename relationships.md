# Olist Database Relationships

> A quick reference for understanding the Olist E-Commerce Database.
>
> **Dataset:** Brazilian E-Commerce Public Dataset by Olist

---

# Database Overview

```
customers
    │
    │ customer_id
    ▼
orders
    │
    ├──────────────► order_items ─────────────► products ─────────────► category_name_translation
    │                      │
    │                      │
    │                      ▼
    │                  sellers
    │
    ├──────────────► order_payments
    │
    └──────────────► order_reviews

customers
    │
    ▼
geolocation

sellers
    │
    ▼
geolocation
```

---

# Relationship Summary

| Parent Table | Child Table | Relationship | Join Column |
|--------------|------------|-------------|------------|
| customers | orders | 1 : Many | customer_id |
| orders | order_items | 1 : Many | order_id |
| orders | order_payments | 1 : Many | order_id |
| orders | order_reviews | 1 : 1 (mostly) | order_id |
| products | order_items | 1 : Many | product_id |
| sellers | order_items | 1 : Many | seller_id |
| products | category_name_translation | Many : 1 | product_category_name |
| customers | geolocation | Many : 1 | zip_code_prefix |
| sellers | geolocation | Many : 1 | zip_code_prefix |

---

# Table Details

---

## 1. customers

### Primary Key

```text
customer_id
```

### Connected To

```
customers.customer_id
          │
          ▼
orders.customer_id
```

### Relationship

```
1 Customer
      │
      ▼
Many Orders
```

---

## 2. orders

### Primary Key

```text
order_id
```

### Foreign Key

```text
customer_id
```

### Connected To

```
customers
order_items
order_payments
order_reviews
```

### Relationship

```
orders
   │
   ├────────► order_items
   │
   ├────────► order_payments
   │
   └────────► order_reviews
```

---

## 3. order_items

### Logical Primary Key

```text
(order_id, order_item_id)
```

### Foreign Keys

```text
order_id
product_id
seller_id
```

### Relationship

```
orders
    │
    ▼
order_items
    │
    ├────────► products
    │
    └────────► sellers
```

---

## 4. products

### Primary Key

```text
product_id
```

### Connected To

```
order_items.product_id
```

### Category Mapping

```
products.product_category_name
                │
                ▼
category_name_translation.product_category_name
```

---

## 5. sellers

### Primary Key

```text
seller_id
```

### Connected To

```
order_items.seller_id
```

---

## 6. order_payments

### Logical Primary Key

```text
(order_id, payment_sequential)
```

### Foreign Key

```text
order_id
```

Contains payment information for each order.

---

## 7. order_reviews

### Primary Key

```text
review_id
```

### Foreign Key

```text
order_id
```

Contains customer ratings and review comments.

---

## 8. geolocation

Unlike the other tables, this table **does not use IDs**.

It is connected using **ZIP Code Prefix**.

```
customers.customer_zip_code_prefix
                 │
                 ▼
geolocation.geolocation_zip_code_prefix

sellers.seller_zip_code_prefix
                 │
                 ▼
geolocation.geolocation_zip_code_prefix
```

---

## 9. category_name_translation

### Primary Key

```text
product_category_name
```

### Connected To

```
products.product_category_name
```

Purpose:

```
Portuguese Category
        │
        ▼
English Category
```

Example

```
beleza_saude
      │
      ▼
health_beauty
```

---

# Common Join Paths

### Customer → Orders

```
customers
    │
    ▼
orders
```

---

### Customer → Products Purchased

```
customers
    │
    ▼
orders
    │
    ▼
order_items
    │
    ▼
products
```

---

### Customer → Sellers

```
customers
    │
    ▼
orders
    │
    ▼
order_items
    │
    ▼
sellers
```

---

### Customer → Payments

```
customers
    │
    ▼
orders
    │
    ▼
order_payments
```

---

### Customer → Reviews

```
customers
    │
    ▼
orders
    │
    ▼
order_reviews
```

---

### Seller → Products Sold

```
sellers
    │
    ▼
order_items
    │
    ▼
products
```

---

### Product → Category

```
products
    │
    ▼
category_name_translation
```

---

# Quick Join Reference

| Goal | Join Path |
|------|-----------|
| Find customer orders | customers → orders |
| Find products purchased | customers → orders → order_items → products |
| Find seller of a product | products → order_items → sellers |
| Find payment details | orders → order_payments |
| Find review details | orders → order_reviews |
| Find product category | products → category_name_translation |
| Find customer location | customers → geolocation |
| Find seller location | sellers → geolocation |

---

# Primary Keys

| Table | Primary Key |
|--------|-------------|
| customers | customer_id |
| orders | order_id |
| order_items | (order_id, order_item_id) |
| products | product_id |
| sellers | seller_id |
| order_payments | (order_id, payment_sequential) |
| order_reviews | review_id |
| geolocation | *(No primary key)* |
| category_name_translation | product_category_name |

---

# Foreign Keys

| Table | Foreign Key |
|--------|-------------|
| orders | customer_id |
| order_items | order_id |
| order_items | product_id |
| order_items | seller_id |
| order_payments | order_id |
| order_reviews | order_id |

---

## Notes

- One customer can place **many orders**.
- One order can contain **multiple products**.
- One product can be sold by **multiple sellers** across different orders.
- A seller can sell **many products**.
- Payment details are stored separately from orders.
- Reviews are stored separately from orders.
- Product categories are stored in Portuguese and translated using `category_name_translation`.
- Geolocation joins are based on ZIP code prefixes, not IDs.

---


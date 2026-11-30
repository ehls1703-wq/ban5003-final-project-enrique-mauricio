\copy (SELECT order_id, customer_id, order_status, order_purchase_timestamp, order_estimated_delivery_date FROM olist.orders) TO 'data/orders.csv' WITH CSV HEADER
\copy (SELECT review_id, order_id, review_score, review_creation_date, review_answer_timestamp FROM olist.order_reviews) TO 'data/order_reviews.csv' WITH CSV HEADER
\copy (SELECT order_id, order_item_id, product_id, seller_id, price, freight_value FROM olist.order_items) TO 'data/order_items.csv' WITH CSV HEADER
\copy (SELECT customer_id, customer_state FROM olist.customers) TO 'data/customers.csv' WITH CSV HEADER
\copy (SELECT product_id, product_category_name, product_weight_g FROM olist.products) TO 'data/products.csv' WITH CSV HEADER

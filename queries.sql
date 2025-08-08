-- 1. Top 5 Best-Selling Products (by Quantity)
SELECT p.product_name, SUM(oi.quantity) AS total_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC
LIMIT 5;

-- 2. Revenue by Brand
SELECT b.brand_name, SUM(oi.quantity * oi.list_price) AS total_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN brands b ON p.brand_id = b.brand_id
GROUP BY b.brand_name
ORDER BY total_revenue DESC;

-- 3. Monthly Sales Revenue
SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS month,
       SUM(oi.quantity * oi.list_price - oi.discount) AS monthly_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY month
ORDER BY month;

-- 4. Top 5 Customers by Spend
SELECT c.customer_id, c.first_name, c.last_name,
       SUM(oi.quantity * oi.list_price - oi.discount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id
ORDER BY total_spent DESC
LIMIT 5;

-- 5. Staff Order Count
SELECT s.first_name, s.last_name, COUNT(o.order_id) AS orders_handled
FROM staffs s
JOIN orders o ON s.staff_id = o.staff_id
GROUP BY s.staff_id
ORDER BY orders_handled DESC;

-- 6. Staff Revenue Generated
SELECT s.first_name, s.last_name, 
       SUM(oi.quantity * oi.list_price - oi.discount) AS revenue_generated
FROM staffs s
JOIN orders o ON s.staff_id = o.staff_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY s.staff_id
ORDER BY revenue_generated DESC;

-- 7. Products with Low Stock (less than 5 units in any store)
SELECT p.product_name, st.store_id, st.quantity
FROM stocks st
JOIN products p ON st.product_id = p.product_id
WHERE st.quantity < 5;

-- 8. Total Products in Each Category
SELECT c.category_name, COUNT(p.product_id) AS product_count
FROM categories c
JOIN products p ON c.category_id = p.category_id
GROUP BY c.category_id;

-- 9. Revenue by Store
SELECT st.store_name,
       SUM(oi.quantity * oi.list_price - oi.discount) AS store_revenue
FROM stores st
JOIN orders o ON st.store_id = o.store_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY st.store_id
ORDER BY store_revenue DESC;

-- 10. Create View for Monthly Sales Summary
CREATE VIEW monthly_sales_summary AS
SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS month,
       SUM(oi.quantity * oi.list_price - oi.discount) AS total_sales
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY month;
-- Advanced Business Analysis

-- 1. Total revenue per customer
SELECT c.name,
       SUM(s.quantity * p.price) AS total_revenue
FROM sales s
JOIN customers c ON s.customer_id = c.customer_id
JOIN products p ON s.product_id = p.product_id
GROUP BY c.name;

-- 2. Revenue by customer segment
SELECT c.segment,
       SUM(s.quantity * p.price) AS segment_revenue
FROM sales s
JOIN customers c ON s.customer_id = c.customer_id
JOIN products p ON s.product_id = p.product_id
GROUP BY c.segment;

-- 3. Top 2 customers by revenue (Window Function)
SELECT *
FROM (
    SELECT c.name,
           SUM(s.quantity * p.price) AS revenue,
           RANK() OVER (ORDER BY SUM(s.quantity * p.price) DESC) AS rank
    FROM sales s
    JOIN customers c ON s.customer_id = c.customer_id
    JOIN products p ON s.product_id = p.product_id
    GROUP BY c.name
) ranked_customers
WHERE rank <= 2;

-- 4. Monthly sales trend
SELECT DATE_TRUNC('month', sale_date) AS month,
       SUM(s.quantity * p.price) AS monthly_revenue
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY month
ORDER BY month;

-- 5. Customers with repeat purchases
SELECT customer_id, COUNT(*) AS purchase_count
FROM sales
GROUP BY customer_id
HAVING COUNT(*) > 1;

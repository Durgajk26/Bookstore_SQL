SELECT SUM(total_amount) AS total_revenue
FROM sales;

SELECT customer_id,
       COUNT(*)        AS number_of_orders,
       SUM(quantity)   AS total_books_bought,
       SUM(total_amount) AS total_spent
FROM sales
GROUP BY customer_id
ORDER BY total_spent DESC;

SELECT customer_id,
       SUM(total_amount) AS total_spent
FROM sales
GROUP BY customer_id
HAVING SUM(total_amount) > 25
ORDER BY total_spent DESC;

SELECT EXTRACT(MONTH FROM sale_date) AS month,
       COUNT(*)                      AS num_sales,
       SUM(total_amount)             AS monthly_revenue
FROM sales
WHERE EXTRACT(YEAR FROM sale_date) = 2024
GROUP BY month
ORDER BY month;

SELECT title,
       price,
       CASE
           WHEN price < 9.00  THEN 'Budget'
           WHEN price < 13.00 THEN 'Standard'
           ELSE 'Premium'
       END AS price_tier
FROM books
ORDER BY price;
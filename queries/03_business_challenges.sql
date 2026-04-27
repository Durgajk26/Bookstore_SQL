SELECT b.title,
       SUM(s.total_amount) AS revenue
FROM sales s
JOIN books b ON s.book_id = b.book_id
GROUP BY b.title
ORDER BY revenue DESC
LIMIT 3;

SELECT c.full_name, c.email, MAX(s.sale_date) AS last_purchase
FROM customers c
LEFT JOIN sales s ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.full_name, c.email
HAVING MAX(s.sale_date) < CURRENT_DATE - INTERVAL '90 days'
    OR MAX(s.sale_date) IS NULL
ORDER BY last_purchase;
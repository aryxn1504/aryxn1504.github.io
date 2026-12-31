-- SQL Sales Analytics Queries (executed on sales_data.csv via SQLite)
SELECT region, COUNT(*) AS orders, ROUND(SUM(revenue), 2) AS total_revenue,
       ROUND(100.0 * SUM(returned) / COUNT(*), 1) AS return_rate_pct
FROM sales GROUP BY region ORDER BY total_revenue DESC;

SELECT substr(order_date, 1, 7) AS month, COUNT(*) AS orders, ROUND(SUM(revenue), 2) AS revenue
FROM sales GROUP BY month ORDER BY month;

SELECT category, ROUND(SUM(revenue), 2) AS revenue FROM sales GROUP BY category ORDER BY revenue DESC;

SELECT sales_rep, COUNT(*) AS deals, ROUND(SUM(revenue), 2) AS revenue
FROM sales GROUP BY sales_rep ORDER BY revenue DESC;

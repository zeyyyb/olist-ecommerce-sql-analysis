-- 2) Where do customers live? Top 10 states with their share of all customers
SELECT customer_state,
       COUNT(*) AS musteri_sayisi,
       ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM customers), 1) AS yuzde
FROM customers
GROUP BY customer_state
ORDER BY musteri_sayisi DESC
LIMIT 10;

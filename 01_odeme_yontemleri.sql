-- 1) How do customers pay? (3 rows with payment_type 'not_defined' and value 0 are removed)
SELECT payment_type, COUNT(*) AS adet, ROUND(AVG(payment_value), 2) AS ortalama_tutar
FROM order_payments
WHERE payment_type <> 'not_defined'
GROUP BY payment_type
ORDER BY adet DESC;

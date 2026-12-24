-- 3) Monthly delivered orders and revenue (2016 excluded: incomplete data)
SELECT TO_CHAR(o.order_purchase_timestamp, 'YYYY-MM') AS ay,
       COUNT(DISTINCT o.order_id) AS siparis_sayisi,
       ROUND(SUM(oi.price), 0) AS ciro
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
  AND o.order_purchase_timestamp >= '2017-01-01'
GROUP BY ay
ORDER BY ay;

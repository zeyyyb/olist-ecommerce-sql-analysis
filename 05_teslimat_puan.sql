-- 5) Do late deliveries hurt review scores?
-- Late = delivered after the estimated delivery date shown to the customer
SELECT CASE WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date
            THEN 'gec'
            ELSE 'zamaninda'
       END AS teslimat,
       COUNT(*) AS siparis_sayisi,
       ROUND(AVG(r.review_score), 2) AS ortalama_puan
FROM orders o
JOIN order_reviews r ON r.order_id = o.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY teslimat;

-- 4) Top 10 product categories by revenue
SELECT t.product_category_name_english AS kategori,
       COUNT(*) AS satilan_urun,
       ROUND(SUM(oi.price), 0) AS ciro
FROM order_items oi
JOIN products p ON p.product_id = oi.product_id
JOIN product_category_name_translation t ON t.product_category_name = p.product_category_name
GROUP BY kategori
ORDER BY ciro DESC
LIMIT 10;

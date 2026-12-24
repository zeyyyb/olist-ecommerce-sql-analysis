# Olist E-Commerce Analysis with SQL (PostgreSQL)

**Business question:** What drives customer satisfaction at a Brazilian online marketplace, and where should the company focus?

I analysed ~100,000 real orders (2016–2018) from **Olist**, a Brazilian e-commerce marketplace, using SQL in PostgreSQL. The project looks at payments, customer locations, sales growth, product categories and delivery performance.

## Key findings

**1. Late deliveries go together with much worse reviews.**
8% of orders arrive after the estimated delivery date. These orders get an average review score of **2.57 / 5**, compared to **4.29** for orders that arrive on time.

**2. Sales grew ~9x in one year, then levelled off.**
Monthly delivered orders rose from 750 (Jan 2017) to around 7,000 (early 2018). The peak was **November 2017 (Black Friday): 7,289 orders and ~988K BRL revenue**. In 2018, orders stayed at 6–7K per month.

**3. Health & beauty brings the most revenue, but volume and revenue are not the same.**
Health & beauty leads with ~1.26M BRL. Bed, bath & table sells the most items (11,115) but ranks 3rd in revenue because its products are cheaper. Watches & gifts sells about half as many items and still ranks 2nd, with an average item price more than twice as high.

**4. Customers are concentrated in the south-east.**
42% of customers live in São Paulo (SP). The top 3 states (SP, RJ, MG) make up 67% of all customers.

**5. Most customers pay by credit card.**
Credit card is used in ~74% of payments (average 163 BRL), followed by boleto (~19%), a Brazilian bank-slip payment method.

## Recommendation

Delivery reliability is the clearest lever for customer satisfaction in this data. Olist should improve logistics where deliveries are often late and show more realistic delivery estimates, so customers are not disappointed.

## Analyses

| # | Question | SQL file | SQL used |
|---|---|---|---|
| 1 | How do customers pay? | [01_odeme_yontemleri.sql](01_odeme_yontemleri.sql) | `GROUP BY`, `COUNT`, `AVG`, `ROUND`, `WHERE` |
| 2 | Where do customers live? | [02_musteri_eyaletleri.sql](02_musteri_eyaletleri.sql) | `GROUP BY`, subquery for percentages |
| 3 | How did sales develop month by month? | [03_aylik_satislar.sql](03_aylik_satislar.sql) | `JOIN`, `TO_CHAR` (dates), `COUNT(DISTINCT)`, `SUM` |
| 4 | Which categories bring the most revenue? | [04_kategori_ciro.sql](04_kategori_ciro.sql) | 3-table `JOIN`, `SUM`, `ORDER BY`, `LIMIT` |
| 5 | Do late deliveries hurt reviews? | [05_teslimat_puan.sql](05_teslimat_puan.sql) | `JOIN`, `CASE WHEN`, `AVG`, `IS NOT NULL` |

## Charts

**Late vs on-time deliveries: average review score**

![Delivery vs review score](05_teslimat_puan.png)

**Monthly delivered orders**

![Monthly sales](03_aylik_satislar.png)

**Top 10 categories by revenue**

![Top categories](04_kategori_ciro.png)

**Customers by state (%)**

![Customers by state](02_musteri_eyaletleri.png)

**Payment methods**

![Payment methods](01_odeme_yontemleri.png)

## Data

- **Source:** [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) on Kaggle (real, anonymised data).
- **Size:** 99,441 orders, 112,650 order items, 32,951 products, 99,224 reviews.
- **Currency:** Brazilian real (BRL).
- **License:** CC BY-NC-SA 4.0 (non-commercial use).
- **Data cleaning:** The monthly trend (analysis 3) and the delivery analysis (analysis 5) use delivered orders only. 2016 is excluded from the monthly trend because data collection had only just started. 3 payments with type `not_defined` and value 0 were removed.

## Tools

PostgreSQL · pgAdmin 4 · Python (matplotlib) for charts

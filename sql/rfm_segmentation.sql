-- RFM segmentation (SQLite). Input table: sales(CustomerID, Invoice, InvoiceDate, Revenue)
-- Scores run from 1 (lowest) to 5 (best). CUME_DIST gives tied customers the same score.
WITH customer AS (
    SELECT CustomerID,
           MAX(InvoiceDate)        AS last_purchase,
           COUNT(DISTINCT Invoice) AS frequency,
           ROUND(SUM(Revenue), 2)  AS monetary
    FROM sales
    GROUP BY CustomerID
),
ranked AS (
    SELECT *,
           CUME_DIST() OVER (ORDER BY DATE(last_purchase)) AS r_pct,
           CUME_DIST() OVER (ORDER BY frequency)           AS f_pct,
           CUME_DIST() OVER (ORDER BY monetary)            AS m_pct
    FROM customer
),
scored AS (
    SELECT CustomerID, last_purchase, frequency, monetary,
           MIN(5, CAST(r_pct * 5 AS INTEGER) + 1) AS r,
           MIN(5, CAST(f_pct * 5 AS INTEGER) + 1) AS f,
           MIN(5, CAST(m_pct * 5 AS INTEGER) + 1) AS m
    FROM ranked
)
SELECT *,
       CASE
           WHEN r >= 4 AND f >= 4 AND m >= 4 THEN 'Champions'
           WHEN r >= 3 AND f >= 4            THEN 'Loyal'
           WHEN r <= 2 AND f >= 4            THEN 'At Risk'
           WHEN r >= 4 AND f <= 2            THEN 'New / Recent'
           WHEN r <= 2 AND f <= 2            THEN 'Lost'
           ELSE 'Needs Attention'
       END AS segment
FROM scored;

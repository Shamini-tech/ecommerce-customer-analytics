# E-Commerce Customer Analytics

Which customers come back, and which ones bring in the money? This project analyses two years of transactions from a UK online retailer using Python and SQL.

## Key results

| Measure | Value |
|---|---|
| Revenue | £16.5 million |
| Orders | 36,337 |
| Customers | 5,839 |
| Average order value | £454.68 |
| Customers with more than one order | 72.4% |

- **Champions** are 22.8% of customers but bring 69.9% of revenue.
- About **1 in 5** new customers (20.9%) buys again in the month after the first purchase. The figure is 18.4% in month 12.
- Revenue rises sharply from September to November; November is the best month in both years.
- The United Kingdom accounts for 83.6% of revenue.

## What the business could do

- Keep Champions with early access or loyalty rewards, as revenue depends heavily on them.
- Contact **At Risk** customers (7.7% of customers, 6.7% of revenue) with a win-back offer.
- Give new customers a reason to place a second order within the first month.
- Plan stock and campaigns before September.

## Charts

![Monthly revenue](images/monthly_revenue.png)

![Cohort retention](images/cohort_retention.png)

![RFM segments](images/rfm_segments.png)

## Method

1. **Cleaning:** removed exact duplicates, rows without a customer ID, non-product codes (postage, fees) and zero prices. Each cancellation was matched to an earlier purchase with the same customer, product, price and quantity, and both were removed.
2. **Cohort retention:** customers are grouped by the month of their first purchase. December 2011 is excluded because it is incomplete.
3. **RFM segmentation:** written in SQL with CTEs and window functions ([sql/rfm_segmentation.sql](sql/rfm_segmentation.sql)). Recency, frequency and monetary value are scored 1 to 5.

| Segment | Rule (R = recency, F = frequency, M = monetary) |
|---|---|
| Champions | R ≥ 4, F ≥ 4, M ≥ 4 |
| Loyal | R ≥ 3, F ≥ 4 (not Champions) |
| At Risk | R ≤ 2, F ≥ 4 |
| New / Recent | R ≥ 4, F ≤ 2 |
| Lost | R ≤ 2, F ≤ 2 |
| Needs Attention | everyone else |

## Limitations

- Rows without a customer ID are left out, so the revenue above is lower than the retailer's total.
- Partial or unmatched cancellations are not netted off.
- The December 2009 cohort includes existing customers, because the data starts in that month.

## Run it

1. Download [Online Retail II](https://archive.ics.uci.edu/dataset/502/online+retail+ii) and put `online_retail_II.xlsx` in the `data/` folder.
2. Run:

```bash
pip install -r requirements.txt
jupyter notebook Ecommerce_Customer_Cohort_Analysis.ipynb
```

## Data

Chen, D. (2012). *Online Retail II* [Dataset]. UCI Machine Learning Repository. https://doi.org/10.24432/C5CG6D. Licensed under CC BY 4.0.

## 👤 Author

Shamini S

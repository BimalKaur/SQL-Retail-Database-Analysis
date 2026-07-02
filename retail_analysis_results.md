# Retail Database Analysis — Query Results

Generated from `retail_database.db` (80 customers, 35 products, 600 orders, ~1,450 line items).

## 1. Total Revenue & Order Count

| total_orders | total_revenue |
|---|---|
| 400 | 98021.99 |

## 2. Revenue by Category

| category_name | revenue | units_sold |
|---|---|---|
| Sports & Outdoors | 22959.02 | 398 |
| Electronics | 17645.66 | 434 |
| Apparel | 16229.1 | 390 |
| Toys & Games | 12874.16 | 484 |
| Home & Kitchen | 12783.09 | 391 |
| Beauty | 9380.55 | 445 |
| Books | 6150.41 | 359 |

## 3. Top 10 Best-Selling Products

| product_name | units_sold | revenue |
|---|---|---|
| Adjustable Dumbbell Set | 118 | 11798.82 |
| Women's Denim Jacket | 86 | 5159.14 |
| Blender 600W | 98 | 4899.02 |
| Wireless Earbuds | 80 | 4799.2 |
| 4K Streaming Stick | 115 | 4598.85 |
| Camping Tent 2-Person | 49 | 4409.51 |
| Bluetooth Speaker | 98 | 4409.02 |
| Running Shoes | 66 | 4289.34 |
| Hiking Backpack | 70 | 3849.3 |
| Rain Jacket | 71 | 3549.29 |

## 4. Monthly Revenue Trend

| month | revenue |
|---|---|
| 2024-01 | 5871.44 |
| 2024-02 | 5957.14 |
| 2024-03 | 3691.78 |
| 2024-04 | 6594.26 |
| 2024-05 | 5886.31 |
| 2024-06 | 5148.77 |
| 2024-07 | 5866.05 |
| 2024-08 | 8008.1 |
| 2024-09 | 4137.64 |
| 2024-10 | 7484.88 |
| 2024-11 | 6403.05 |
| 2024-12 | 5291.39 |
| 2025-01 | 7049.81 |
| 2025-02 | 4799.32 |
| 2025-03 | 1779.37 |
| 2025-04 | 3845.9 |
| 2025-05 | 4900.47 |
| 2025-06 | 5306.31 |

## 5. Top 10 Customers by Lifetime Spend

| customer_id | customer_name | city | order_count | lifetime_spend |
|---|---|---|---|---|
| 21 | Liam Silva | Sao Paulo | 12 | 3595.09 |
| 26 | Liam Brown | Toronto | 8 | 3110.15 |
| 37 | Olga Silva | Sao Paulo | 8 | 2371.47 |
| 43 | Diego Silva | New York | 8 | 2345.32 |
| 46 | Elena Costa | Sao Paulo | 7 | 2332.48 |
| 34 | Wei Petrov | Toronto | 6 | 2320.52 |
| 53 | Sofia Kim | Toronto | 7 | 2310.43 |
| 6 | Lucas Murphy | New York | 12 | 2241.38 |
| 24 | Ivan Dubois | Sao Paulo | 5 | 2222.53 |
| 36 | Kenji Silva | Singapore | 9 | 2174.32 |

## 6. Order Status Breakdown

| status | order_count | pct_of_orders |
|---|---|---|
| Completed | 295 | 49.2 |
| Cancelled | 112 | 18.7 |
| Shipped | 105 | 17.5 |
| Returned | 88 | 14.7 |

## 7. Avg Order Value by City

| city | avg_order_value |
|---|---|
| Sao Paulo | 292.67 |
| Toronto | 281.57 |
| London | 262.29 |
| Dubai | 259.51 |
| Sydney | 254.31 |
| Tokyo | 249.03 |
| Berlin | 234.76 |
| New York | 223.19 |
| Singapore | 182.44 |
| Mumbai | 170.29 |

## 9. Products Never Ordered

| product_name | unit_price |
|---|---|

## 10. Category Revenue Contribution (%)

| category_name | category_revenue | pct_of_total |
|---|---|---|
| Sports & Outdoors | 22959.02 | 23.4 |
| Electronics | 17645.66 | 18.0 |
| Apparel | 16229.1 | 16.6 |
| Toys & Games | 12874.16 | 13.1 |
| Home & Kitchen | 12783.09 | 13.0 |
| Beauty | 9380.55 | 9.6 |
| Books | 6150.41 | 6.3 |

## Key Insights

- **Revenue concentration:** the top-performing category and top 10 products (see sections 2 & 3) account for a disproportionate share of total revenue — a classic Pareto pattern worth highlighting in an interview.
- **Order health:** the status breakdown (section 6) shows what fraction of orders are cancelled/returned, a direct signal of fulfillment or product-quality issues.
- **Customer value:** the top 10 customers by lifetime spend (section 5) are strong candidates for a loyalty or VIP outreach program.
- **Geographic performance:** average order value varies by city (section 7), which can inform regional marketing spend.
- **Dead stock:** any products in section 9 have never been ordered and are candidates for discontinuation or promotion.

## Skills Demonstrated
Multi-table JOINs, aggregate functions (`SUM`, `COUNT`, `AVG`), subqueries, `GROUP BY`/`HAVING`, date functions (`strftime`), percentage-of-total calculations, and business-insight framing (RFM-style customer value, dead-stock detection, Pareto analysis).

# E-Commerce Customer Churn & Revenue Analytics

End-to-end Data Analytics project analyzing **96,470 delivered e-commerce orders** from the Brazilian Olist public dataset using **PostgreSQL 16** and **Looker Studio**.

## Tech Stack
- **Database & ETL:** PostgreSQL 16 (staging tables, schema normalization, SQL views)
- **Analysis:** SQL (CTEs, Window Functions like `LAG()`, aggregations)
- **Visualization:** Google Looker Studio

## Project Structure
- `data/` — Raw Olist CSV datasets (`customers`, `orders`, `order_items`, `payments`)
- `sql/01_schema.sql` — Relational database schema
- `sql/02_cleaning.sql` — Duplicate checks & `clean_orders` view
- `sql/03_analysis.sql` — Business KPI queries (MoM Growth, Retention, Churn)
- `exports/` — Curated CSV outputs powering the dashboard
- `dashboard_screenshots/` — Final dashboard visuals

## Key Business Insights
- **Retention Gap:** **97.00%** of customers (`90,549`) are one-time buyers; only **3.00%** (`2,801`) are repeat buyers.
- **Revenue Concentration:** **SP** leads with `40,493` orders (`5.77M` revenue), followed by **RJ** (`12,350` orders, `2.06M`) and **MG** (`11,354` orders, `1.82M`).
- **Delivery Speed Variance:** SP averages **8.3 days** delivery, whereas RJ averages **14.9 days** and BA averages **18.8 days** — a key operational area to improve customer experience.

## Dashboard Preview
![E-Commerce Dashboard](dashboard_screenshots/dashboard.png)

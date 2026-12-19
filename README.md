# Maven Fuzzy Factory - E-commerce Sales Performance & Customer Behaviour Analysis

An end-to-end analytics project built for **Week 2** of the **AnalystLab Africa** Data Analytics Internship. This project transforms raw e-commerce transaction and web session logs into an interactive **Power BI dashboard** supported by **Excel** data preparation and **SQL** analysis.

---

## Project Overview

Management needs clear visibility into traffic acquisition, conversion efficiency, revenue trends, product performance, and refund leakage across the Maven Fuzzy Factory storefront (`2012–2015`).

### Core KPIs Tracked
| Metric | Value | Notes |
| :--- | :--- | :--- |
| **Website Sessions** | `473K` | Total recorded sessions across all channels |
| **Total Orders** | `32K` | Completed orders (`orders_mav`) |
| **Total Revenue** | `$1.94M` | Gross product revenue |
| **Average Order Value (AOV)** | `$59.99` | Revenue per completed order |
| **Total Refunds** | `$85.34K` | ~4.4% of gross revenue |
| **Conversion Rate** | `6.83%` | `DIVIDE([Total orders], [Website Sessions], 0)` |

---

## Tools & Technologies
* **Microsoft Excel:** Initial inspection, splitting combined timestamps into separate `created_date` and `created_time` columns, and data type standardization.
* **SQL (MySQL):** Exploratory querying, table checks, and KPI/refund aggregations.
* **Power BI Desktop:** Star-schema/relationship modeling, DAX measures, interactive slicers, date hierarchy drill-downs, and dashboard design.

---

## Data Preparation & Modeling Highlights

1. **Timestamp Splitting in Excel:** Split the raw `created_at` datetime column across tables (`website_sessions`, `orders_mav`, `order_items`, `order_item_refunds`) into dedicated **`created_date`** and **`created_time`** columns to simplify time-based grouping and reporting.
2. **Resolving Ambiguous Filter Paths in Power BI:**
   * Established the active filter chain: `products[product_id]` (1:\*) → `order_items[product_id]` (\*:1) ← `order_item_refunds[order_item_id]`.
   * Set cardinality on `order_item_refunds` → `order_items` to **Many to one (\*:1)** with **Single** cross-filter direction.
   * Deactivated the direct `order_item_refunds[order_id]` → `orders_mav[order_id]` link to eliminate Power BI's ambiguous path error and allow `Refund Analysis` to slice accurately by product.
3. **Formatting & Hierarchy Standards:**
   * Formatted `Total Orders` and `Website Sessions` as whole numbers (no `$` symbol), `Total Revenue`/`Total Refunds`/`AOV` as currency, and `Conversion Rate` as percentage (2 decimal places).
   * Enabled `Year` → `Month` hierarchy expansion on `Revenue by Month` for chronological monthly trends.

---

## Dashboard Preview

![Dashboard Preview](Dashboard%20Screenshot.png)

### Interactive Features
* **Slicers:** Date, Product (`product_name`), Marketing Channel (`utm_source`), and Device Type (`device_type`).
* **Visuals:** KPI scorecard strip, `Revenue by Month` line chart, `Top Performing Products` bar chart, `Refund Analysis` bar chart, `Sessions by Marketing Channel` donut chart, and `Sessions by Device Type` donut chart.

---

## Key Business Insights & Recommendations

1. **Strong Funnel Efficiency with Upsell Potential:** `473K` sessions converted into `32K` orders (`6.83%` CVR) at a `$59.99` AOV. Focus on maintaining checkout speed while testing product bundles to push AOV higher.
2. **Revenue Concentration in Flagship SKU:** *The Original Mr. Fuzzy* drives both the highest revenue and the highest dollar refund volume. Protect quality control and product-page expectations while promoting secondary SKUs (*The Forever Love Bear*, *The Birthday Sugar Panda*, *The Hudson River Mini bear*).
3. **Item-Level Refund Tracking:** With `$85.34K` in refunds (~`4.4%` of revenue), linking refunds at the `order_item_id` level enables accurate per-product refund rate monitoring rather than blunt order-level totals.
4. **Seasonality & Growth Planning:** Monthly trend drill-downs highlight multi-year scaling and seasonal peaks. Align inventory planning and ad budgets ahead of peak months.
5. **Channel & Device Optimization:** Cross-filtering by `utm_source` and `device_type` reveals differences in traffic share across `gsearch`, `bsearch`, `socialbook`, direct/null traffic, desktop, and mobile. Reallocate spend toward channels with strong conversion-to-refund ratios.

---

## Repository Structure
* `docs/data_cleaning_notes.md` - Full documentation of Excel cleaning steps, table schemas, and Power BI relationship fixes.
* sql/week2_sql-code.sql-SQL queries exploration and KPI verification.
* `powerbi/` - Complete `.pbix` dashboard file.
* `reports/` - Analytical PDF report with executive summary and recommendations.

---

## Datasets

This project uses the Maven Fuzzy Factory e-commerce dataset. Because GitHub's browser uploader caps individual files at 25 MiB, the four smaller tables are committed in the repository while larger tables (`website_sessions` and `website_pageviews`) are distributed as archives.

### Smaller Tables (In Repository)
- `order_item_refunds.csv`
- `order_items.csv`
- `orders_mav.csv`
- `products.csv`

### Raw & Cleaned Downloads
- **Raw datasets:** [Download Raw Datasets](https://drive.google.com/drive/folders/11vqqL7EXGTSHiDfv0RIoUr2cP8ZmR7VG?usp=sharing)
- **Cleaned datasets:** [Download Cleaned Datasets](https://drive.google.com/drive/folders/1jYcb__6UILbMxm9xVe_RiiwB2NJQ3-DE?usp=sharing)

---

## Author
* **Chidiebele Michael Ajabosikwa**
* **Week 2 Project - AnalystLab Africa Data Analytics Internship**
* LinkedIn: [www.linkedin.com/in/michael-ajabosikwa-12441a267]
* X (Twitter): [https://x.com/ChiefBaruda]

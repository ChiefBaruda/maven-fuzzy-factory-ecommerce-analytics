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

## Key Findings

1. **Good Sales Conversion:** Out of 473K website visits, the store made 32K orders (a 6.83% conversion rate), with customers spending an average of $59.99 per order.
2. **One Product Brings in Most Sales:** *The Original Mr. Fuzzy* brings in the highest sales, but it also has the highest number of refunds.
3. **Refunds Add Up:** Total refunds reached $85.34K (about 4.4% of total sales). Checking refunds per item helps show which products like *The Forever Love Bear*, *The Birthday Sugar Panda*, and *The Hudson River Mini Bear* are being returned the most.
4. **Sales Change by Season:** Monthly sales show clear busy seasons and steady growth over time.
5. **Different Results by Channel and Device:** Traffic and sales performance vary across `gsearch`, `bsearch`, `socialbook`, direct visits, desktop, and mobile.

## Recommendations

1. **Increase Order Size:** Offer product bundles at checkout to encourage customers to buy more per order, while keeping the checkout fast and easy.
2. **Improve the Top Product and Promote Others:** Check the quality and product description of *The Original Mr. Fuzzy* to reduce returns, and promote other products more so the store does not rely on just one item.
3. **Track Returns for Each Product:** Keep checking refunds by individual item so the team can quickly spot and fix problem products.
4. **Get Ready for Busy Months:** Stock up on inventory and increase ads before the busiest months of the year.
5. **Spend Ad Money Smarter:** Put more of the ad budget into the channels and devices that bring in the most sales with the fewest returns.

## Conclusion

Maven Fuzzy Factory has strong customer demand and a good sales rate. The store can grow its profits even more by reducing returns on its top products, promoting a wider mix of items, and focusing its ads on the best-performing channels and busy seasons.
---

## Repository Structure
* `docs/data_cleaning_notes.md` - Full documentation of Excel cleaning steps, table schemas, and Power BI relationship fixes.
* sql/week2_sql-code.sql-SQL queries exploration and KPI verification.
* `powerbi/` - Complete `.pbix` dashboard file.
* `reports/` - Analytical PDF report with executive summary and recommendations.

---

## Datasets

The dataset contains six tables from Maven Fuzzy Factory:;

- `order_item_refunds.csv`
- `order_items.csv`
- `orders_mav.csv`
- `products.csv`
- `website_pageviews.csv`
- `website_sessions.csv`

### Raw & Cleaned Downloads
- **Raw datasets:** [Download Raw Datasets](https://drive.google.com/drive/folders/11vqqL7EXGTSHiDfv0RIoUr2cP8ZmR7VG?usp=sharing)
- **Cleaned datasets:** [Download Cleaned Datasets](https://drive.google.com/drive/folders/1jYcb__6UILbMxm9xVe_RiiwB2NJQ3-DE?usp=sharing)

---

## Author
* **Chidiebele Michael Ajabosikwa**
* **Week 2 Project - AnalystLab Africa Data Analytics Internship**
* LinkedIn: [www.linkedin.com/in/michael-ajabosikwa-12441a267]
* X (Twitter): [https://x.com/ChiefBaruda]

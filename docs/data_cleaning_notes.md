# Data Cleaning & Transformation Notes

## Source Tables (Maven Fuzzy Factory Dataset)
* `website_sessions`
* `website_pageviews`
* `orders_mav`
* `order_items`
* `order_item_refunds`
* `products`

## 1. Excel Data Preparation
* **Timestamp Separation:** Raw `created_at` timestamps were separated in **Microsoft Excel** into two distinct columns:
  * **`created_date`** — Formatted as Date (used for monthly/yearly trend analysis and filtering).
  * **`created_time`** — Formatted as Time (preserved for intraday/hour-of-day analysis).
* **Type & Format Verification:** Verified numeric ID columns (`order_id`, `order_item_id`, `product_id`, `website_session_id`), currency columns (`price_usd`, `cogs_usd`, `refund_amount_usd`), and category strings (`product_name`, `utm_source`, `device_type`).
* **Missing Values:** Retained `NULL` values in `website_sessions[utm_source]` to keep session counts reconciled to `473K` (representing direct/organic traffic).

## 2. Power BI Data Model Fixes
* **Issue Encountered:** `Refund Analysis` initially repeated the exact same total (`$85,338.69`) across all four product bars because the `order_item_refunds[order_item_id]` → `order_items[order_item_id]` relationship was **Inactive**.
* **Resolution:**
  1. Deactivated the conflicting direct relationship: `order_item_refunds[order_id]` → `orders_mav[order_id]`.
  2. Changed `order_item_refunds[order_item_id]` → `order_items[order_item_id]` from `1:1 (Both)` to **`Many to one (*:1)`** with **`Single`** cross-filter direction.
  3. Set the relationship to **Active**.
* **Result:** Ambiguous path warnings resolved, and `products[product_name]` now accurately filters `Total Refunds` by product.

## 3. Core DAX Measures
```dax
Conversion Rate = DIVIDE([Total orders], [Website Sessions], 0)

# CDACL006 – Market Analysis

![MySQL](https://img.shields.io/badge/MySQL-5.7-4479A1?logo=mysql&logoColor=white)
![Excel](https://img.shields.io/badge/Excel-Reports-217346?logo=microsoftexcel&logoColor=white)
![Power BI](https://img.shields.io/badge/Power_BI-Dashboard-F2C811?logo=powerbi&logoColor=black)
![Status](https://img.shields.io/badge/Status-Complete-2E7D4F)

An end-to-end retail analytics project completed as part of the **DataMites Data Analytics programme (Project Code: CDACL006)**. This project analyses online grocery ordering behaviour through 20 SQL business questions, Excel reports, an interactive Power BI dashboard, and a final presentation.

---

## 1. Project Overview

### Business Context

An online grocery retailer wants to understand customer purchasing behaviour, product demand, ordering patterns, and repeat purchases to support better business and marketing decisions.

### Project Objectives

- Analyse product distribution across aisles and departments.
- Identify the most popular products and product categories.
- Understand customer ordering frequency and basket size.
- Identify peak ordering hours and days of the week.
- Evaluate product reorder behaviour and repeat-purchase trends.
- Present actionable insights through an interactive Power BI dashboard.

### Project Deliverables

- SQL scripts covering 20 business questions.
- Excel reports for the analysis results.
- Supporting cleaned product and reorder-statistics workbooks.
- Query output screenshots.
- Three-page Power BI dashboard.
- 22-slide project presentation.

---

## 2. Dataset and Database Tables

**Database:** `project_orders`

The project uses the database supplied by DataMites.

| Table | Description |
|---|---|
| `orders` | Order details, customer IDs, order timing and days since prior order |
| `order_products_train` | Product-level order records, cart position and reorder indicator |
| `products` | Product names and aisle/department identifiers |
| `aisles` | Aisle names |
| `departments` | Department names |

Important columns used in the analysis include:

- `order_id`
- `user_id`
- `product_id`
- `aisle_id`
- `department_id`
- `order_hour_of_day`
- `order_dow`
- `days_since_prior_order`
- `reordered`

Tables were joined using their respective key columns to perform product, customer, aisle, department and order-level analysis.

### Product-line Data Note

The project brief references `order_products_prior`. However, the supplied DataMites database contained `order_products_train` instead. Therefore, product-level analysis was performed using the available `order_products_train` table.

### Supporting Product Data

During the final product analysis, issues were identified in some product-name records in the supplied `products` table. A clean `products.csv` file was used as supplementary product master data to match product names and department IDs with the extracted product-level reorder statistics.

The final supporting files are available in the `Data` folder.

---

## 3. Tools and Technologies

| Tool | Purpose |
|---|---|
| MySQL 5.7 | Data exploration, SQL queries, joins and aggregations |
| Microsoft Excel | Result exports, data matching, sorting, filtering and report preparation |
| Power BI Desktop | Interactive dashboard development and visualization |
| Microsoft PowerPoint | Project presentation |

### SQL Concepts Used

- SELECT and WHERE
- INNER JOIN and LEFT JOIN
- GROUP BY and HAVING
- COUNT, SUM and AVG
- ORDER BY and LIMIT
- Subqueries
- Aggregate functions
- Data filtering and sorting

---

## 4. The 20 Business Analysis Questions

| No. | Analysis Question | Key Finding |
|---|---|---|
| Q01 | Top 10 aisles by number of products | Missing, Candy Chocolate and Ice Cream Ice are among the largest aisles by product count. |
| Q02 | Unique departments | 21 departments identified. |
| Q03 | Products per department | Personal Care has the largest product range, with 6,524 products. |
| Q04 | Top 10 products by reorder rate | All ten selected products have a 100% reorder rate, based on relatively small purchase volumes. |
| Q05 | Unique customers who placed orders | 63,100 unique customers. |
| Q06 | Average days between orders per user | Average ordering interval is approximately 13.4 days. |
| Q07 | Peak order hours | 10:00 is the busiest hour, with 88,228 orders. |
| Q08 | Orders by weekday | Sunday has the highest order volume, with 183,939 orders. |
| Q09 | Top 10 most ordered products | Banana leads with 14,136 orders. |
| Q10 | Unique users by department | Produce reaches the highest number of customers, at 22,303. |
| Q11 | Average products per order | Average basket size is 10.53 products. |
| Q12 | Most reordered product by department | Identifies the product with the highest reorder count in each of the 21 departments. Banana leads Produce with 12,461 reorders and an 88.15% reorder rate. |
| Q13 | Products reordered more than once | 20,085 products have a reorder count greater than 1. |
| Q14 | Average products added per order | Average of 10.53 products per order. |
| Q15 | Orders by hour of day | Approximately 65% of orders occur between 09:00 and 16:59. |
| Q16 | Distribution of order sizes | Median basket size is 9 products; maximum basket size is 80. |
| Q17 | Average reorder rate per aisle | Milk has the highest average reorder rate at approximately 79.2%. |
| Q18 | Average order size by weekday | Sunday has the largest average basket size at 11.72 products. |
| Q19 | Top 10 users by number of orders | The top 10 positions have a tie at 100 orders. |
| Q20 | Product counts by aisle and department | 134 aisle-department combinations identified. |

---

## 5. Methodology

The project followed a structured analytical workflow.

### Step 1: Database Exploration

- Explored the supplied database and its tables.
- Examined table structures and important columns.
- Checked order records and product-level information.
- Reviewed the `reordered` indicator and data quality.

### Step 2: SQL Analysis

- Developed SQL queries to answer all 20 business questions.
- Used joins to combine related tables.
- Applied aggregations, filtering and sorting.
- Exported query results for further analysis.

### Step 3: Excel Reporting

- Exported SQL results into Excel workbooks.
- Organised and formatted the results.
- Applied sorting, filtering and data validation.
- Prepared separate reports for the business questions.

### Step 4: Q12 and Q13 Product Reorder Analysis

The direct product-level analysis queries experienced execution timeouts on the supplied server. A combined aggregation approach was used to extract product-level reorder statistics.

The final workflow was:

1. Extracted product-level statistics from `order_products_train` using MySQL.
2. Exported 36,864 product-level records containing purchase counts, reorder counts and reorder rates.
3. Imported the clean `products.csv` file into Excel.
4. Matched product names and department IDs using `product_id` with Excel XLOOKUP.
5. Verified that no `Not Found` values remained in the matched records.
6. Built the Q12 report from the full clean product table (36,864 products): the product with the highest `reorder_count` in each department (21 rows). Ranking by count, not rate, avoids tiny products that reach 100%.
7. Filtered the combined product analysis for `reorder_count > 1` to prepare Q13, resulting in 20,085 records.

### Step 5: Power BI Dashboard

- Imported the prepared Excel reports.
- Created KPI cards and analytical visuals.
- Designed three dashboard pages.
- Added titles, labels and key business insights.

### Step 6: Presentation

Prepared a 22-slide presentation summarising the project objectives, methodology, analysis results, dashboard and business recommendations.

---

## 6. Power BI Dashboard

**Dashboard File:** `CDACL006_Market_Analysis_Dashboard.pbix`

The dashboard contains three pages.

![Executive Overview](Dashboard/Page1_Executive_Overview.png)

![Product and Customer Insights](Dashboard/Page2_Product_Customer_Insights.png)

![Department Reorder Leaders](Dashboard/Page3_Department_Reorder_Leaders.png)

### Page 1: Executive Overview

Visuals and KPIs:

- Total Orders
- Orders With Product Data
- Unique Customers
- Average Products per Order
- Total Departments
- Top 10 Most Ordered Products
- Order Distribution by Hour
- Order Distribution by Day of Week
- Order Size Distribution

### Page 2: Product & Customer Insights

Visuals:

- Product Distribution by Department
- Customer Reach by Department
- Top 10 Aisles by Average Reorder Rate

Key insight:

Personal Care has the widest product range, while Produce and Dairy & Eggs reach more customers, highlighting the difference between product variety and customer demand.

### Page 3: Department Reorder Leaders

Visuals:

- Leading Reordered Product by Department
- Reorder Count
- Total Purchase Records
- Reorder Rate
- Reorder Rate of Leading Products – Top 5 Departments

Key insight:

Reorder rates among department-leading products range from 36.50% in Personal Care to 88.15% in Produce.

---

## 7. Key Business Insights

### Ordering Behaviour

- Approximately 65% of orders occur between 09:00 and 16:59.
- The busiest ordering hour is 10:00.
- Sunday has the highest total order volume.
- Sunday also has the largest average basket size.

### Product Demand

- Banana is the most ordered product, with 14,136 orders.
- Fresh produce is an important contributor to product demand.
- Produce reaches more customers than Personal Care despite having a smaller product catalogue.

### Customer Behaviour

- The analysis identifies 63,100 unique customers.
- Average time between orders is approximately 13.4 days.
- Average basket size is 10.53 products.

### Repeat Purchasing

- 20,085 products have a reorder count greater than one.
- Reorder performance differs considerably across departments.
- Banana leads the Produce department with 12,461 reorder events and an 88.15% reorder rate.
- Lavender Hand Soap leads Personal Care with a 36.50% reorder rate.

### Business Recommendations

Based on the findings:

- Consider promotions during peak ordering hours.
- Explore Sunday and Monday promotional campaigns.
- Use product bundles to encourage larger baskets.
- Promote frequently reordered grocery staples.
- Consider customer re-engagement campaigns around the average two-week ordering interval.
- Review product variety and customer reach across departments.

These are analytical recommendations; their actual business impact would require further testing.

---

## 8. Project Folder Structure

```text
CDACL006_Market_Analysis/
│
├── README.md
│
├── Data/
│   ├── products.csv
│   └── Product_Reorder_Statistics.csv
│
├── SQL/
│   ├── Database Exploration Scripts
│   ├── Data Quality Check Scripts
│   └── Q01 to Q20 SQL Scripts
│
├── Reports/
│   ├── Q01 to Q11 Excel Reports
│   ├── Q12_Most_Reordered_Product_By_Department.xlsx
│   ├── Q12_Q13_Clean_Product_Analysis.xlsx
│   ├── Q13_Products_Reordered_More_Than_Once.xlsx
│   └── Q14 to Q20 Excel Reports
│
├── Screenshots/
│   └── SQL Query Output Screenshots (JPG)
│
├── Dashboard/
│   ├── Page1_Executive_Overview.png
│   ├── Page2_Product_Customer_Insights.png
│   └── Page3_Department_Reorder_Leaders.png
│
├── PowerBI/
│   └── CDACL006_Market_Analysis_Dashboard.pbix
│
└── Presentation/
    └── CDACL006_Market_Analysis_Presentation.pptx
```

### Folder Description

| Folder | Contents |
|---|---|
| `Data/` | Supporting product master data and reorder statistics CSV files |
| `SQL/` | Database exploration and analysis queries |
| `Reports/` | Excel reports and supporting analysis workbooks |
| `Screenshots/` | SQL query execution and result screenshots |
| `Dashboard/` | Screenshots of the three Power BI dashboard pages |
| `PowerBI/` | Interactive Power BI dashboard |
| `Presentation/` | Final project presentation |

---

## 9. How to Use This Repository

### SQL Scripts

1. Open MySQL Workbench.
2. Connect to the relevant MySQL database.
3. Select the database:

```sql
USE project_orders;
```

4. Open the required SQL script from the `SQL/` folder.
5. Execute the query and review the results.

Note: Access to the original DataMites database is not included with this repository.

### Excel Reports

Open the required workbook from the `Reports/` folder to review the corresponding analysis results.

### Power BI Dashboard

1. Open `CDACL006_Market_Analysis_Dashboard.pbix` in Power BI Desktop.
2. If the Excel source paths do not resolve, open **Home → Transform data → Data source settings**.
3. Update the source paths to the local `Reports/` folder.
4. Refresh the dashboard if the required source files are available.

### Presentation

Open `CDACL006_Market_Analysis_Presentation.pptx` in Microsoft PowerPoint to review the project methodology, analysis findings, dashboard and recommendations.

---

## 10. Limitations and Data-Source Notes

- **Product-line table availability:** The project brief references `order_products_prior`, but the supplied database contained `order_products_train`. Product-level analysis therefore uses the available table.
- **Row-limit signature:** The `orders` table and `order_products_train` each hold exactly 1,048,575 rows (one below Excel's 1,048,576-row limit), which suggests the supplied tables were truncated when imported. Totals therefore describe the supplied database, not necessarily the full business.
- **Unmatched products in MySQL:** 333 product IDs used in order lines are missing from the MySQL `products` table. Queries that join that table (Q04, Q09, Q10, Q17) exclude them, so Q17 differs slightly (more than 0.5 points in 4 of 134 aisles, e.g. packaged poultry); the headline results are unchanged. Q12 and Q13 use the clean `products.csv`, which includes these products.
- **Q04 ties:** Several products tie at 100% with 10 purchase records, so the top 10 keeps an arbitrary 10 of the tied rows.
- **Product master data:** Some records in the original supplied `products` table were found to contain concatenated product information. A clean supplementary `products.csv` file was used to match product names and department IDs during the final Q12/Q13 workflow.
- **Product-level coverage:** Product-level findings are based on the available product-order records and matched product information. They should not be interpreted as covering every order in the complete orders table.
- **Small purchase volumes:** Some products in Q04 have 100% reorder rates despite having relatively few purchase records. These rates should be interpreted with their purchase volumes in mind.
- **Tied rankings:** In Q19, multiple users share the same order count, so the selected top 10 may include tied users.
- **Weekday interpretation:** The dashboard interprets `order_dow = 0` as Sunday.
- **Placeholder categories:** The source data contains `missing` as an aisle or department label.
- **Power BI data sources:** The dashboard uses prepared Excel result files rather than connecting directly to the original database.

---

## Conclusion

This project demonstrates an end-to-end retail analytics workflow using MySQL, Excel and Power BI.

It applies SQL querying, data aggregation, data matching, reporting and dashboard development to investigate customer ordering behaviour, product demand and repeat purchasing.

The final deliverables provide a structured view of the analysis results and demonstrate practical data analytics skills through a business-focused project.

---

*Completed as part of the DataMites Data Analytics programme – CDACL006 Market Analysis Capstone Project.*
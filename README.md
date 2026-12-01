# Lanka Mart Sales Analysis (Excel + Power BI)

A small end-to-end analytics project built around sales data for a fictional Sri Lankan supermarket chain. It shows how I take raw transaction data, clean and model it, calculate business metrics, and present the results in dashboards.

> **Data note:** the dataset is synthetic (generated for this portfolio, not real company data). 1,500 orders, 5 branches, 5 product categories, January to October 2026, all values in Sri Lankan Rupees (LKR).

## Power BI Dashboard
![Lanka Mart Sales Dashboard](Dashboard.png)

**Tools:** Excel (data cleaning), Power BI (data model, DAX measures, interactive dashboard)
**Download:** open `Lanka_Mart_Sales.pbix` in Power BI Desktop to explore it interactively.

## What is in this repo

```
lanka-mart-sales-analysis/
├── data/sales_data.csv                      Raw order data (1,500 rows)
├── excel/Lanka_Mart_Sales_Analysis.xlsx     Data table, formulas, summary tables, dashboard
├── powerbi/
│   ├── power_query.m                        Data loading and cleaning (M)
│   ├── dax_measures.dax                     Date table + measures (DAX)
│   └── BUILD_GUIDE.md                       Step-by-step report build
└── images/                                  Dashboard screenshots
```

## Excel dashboard

![Excel dashboard](images/excel_dashboard.png)

**Workbook structure**
- **Data**: Excel Table with calculated columns (`Revenue = Price x Quantity x (1 - Discount)`, month number, month name)
- **Summary**: analysis tables for month, category, branch, payment method, customer type and product, all driven by formulas
- **Dashboard**: KPI cards and four charts that update when the data changes

**Excel skills shown:** structured tables, `SUMIFS`, `COUNTIFS`, `INDEX/MATCH`, `RANK`, `IFERROR`, `TEXT`, conditional formatting (data bars), charts, consistent formatting, print-ready layout.

## Power BI report

*Add your screenshots here after building the report (see `powerbi/BUILD_GUIDE.md`).*

`![Overview page](images/powerbi_overview.png)`

**Power BI skills shown:** Power Query (typing, calculated column), star-style data model with a Date table, DAX measures (time intelligence, ranking, share of total, discount analysis), and multi-page report design with slicers.

## Key findings from the data
- Total revenue is **LKR 1.45 million** from 1,500 orders, with an average order value of about **LKR 968**.
- **Groceries** bring in about 40% of revenue, the largest category by far.
- **Colombo** is the top branch (about 31% of revenue); Jaffna is the smallest (about 13%).
- **April is the peak month** (around LKR 198k, +85% on March), matching the New Year shopping season built into the sample data.
- **Cash** is still the most common payment method (44%), followed by cards (28%) and QR payments (21%).

## How to use
1. Download or clone the repo.
2. Open `excel/Lanka_Mart_Sales_Analysis.xlsx` to explore the Excel work.
3. For Power BI, follow `powerbi/BUILD_GUIDE.md` using `data/sales_data.csv`.

## About
Built by **Aqeelah Lahir** as part of my data analytics portfolio. GitHub: [@Aqeelah18](https://github.com/Aqeelah18)

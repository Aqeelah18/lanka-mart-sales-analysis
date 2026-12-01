# Power BI Build Guide

Follow these steps to build the report from this repo. Estimated time: 60-90 minutes.

## 1. Load and clean the data (Power Query)
1. Open **Power BI Desktop** > **Home > Transform data**.
2. **New Source > Blank Query > Advanced Editor**, paste `power_query.m`, and update the file path.
3. Rename the query to **Sales** and click **Close & Apply**.

## 2. Create the model
1. **Modeling > New table**, paste the `Date` table from `dax_measures.dax`.
2. Select the Date table, then **Table tools > Mark as date table**, using the `Date` column.
3. Select the `Month` column, then **Column tools > Sort by column > Month No**.
4. In **Model view**, create the relationship `Sales[Order Date]` to `Date[Date]` (many-to-one, single direction).
5. **New measure** for each measure in `dax_measures.dax`. Keep them in a dedicated table by using **Enter data** to create an empty table named `_Measures`.

## 3. Report pages

**Page 1 - Executive Overview**
- Cards: Total Revenue, Total Orders, Units Sold, Avg Order Value, Revenue MoM %
- Line chart: Revenue by `Date[Month]`, with Revenue YTD on a second line
- Clustered bar: Revenue by Category
- Column chart: Revenue by Branch
- Slicers: Branch, Category, Customer Type

**Page 2 - Products and Customers**
- Table: Product, Total Revenue, Units Sold, Product Rank, Revenue Share % (with data bars)
- Donut: Revenue by Payment Method
- Matrix: Branch (rows) by Category (columns), Total Revenue as values, with conditional formatting
- Card: Discount % of Gross and Member Revenue %

**Page 3 - Trends**
- Column + line: Revenue by Month with Revenue MoM %
- Heatmap-style matrix: Weekday by Month
- Tooltip page showing Avg Order Value

## 4. Polish
- Consistent theme (teal palette matches the Excel dashboard), aligned visuals, clear titles
- Format numbers as `#,##0`, add "LKR" to titles
- Add a Text box on each page with 1-2 key insights
- Turn on **Sync slicers** across pages

## 5. Publish to GitHub
1. Save as `powerbi/Lanka_Mart_Sales.pbix` (small file, safe to commit).
2. Export each page as an image (**File > Export > Export to PDF**, or use screenshots) and save in `images/`.
3. Add the screenshots to the Power BI section of the main `README.md`.
4. Optional: publish to Power BI Service and share the link if your account allows it.

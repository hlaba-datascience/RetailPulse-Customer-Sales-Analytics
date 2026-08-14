# Data Instructions

1. Download `Online Retail.xlsx` from the UCI source page.
2. Keep the original file unchanged in a local `data/raw/` directory.
3. Import the workbook into Google Sheets or Excel and export it as UTF-8 CSV.
4. Name the converted file `online_retail.csv`.
5. Upload the CSV to BigQuery as table `online_retail_raw`.
6. Use these initial BigQuery column types:

| Column | Type |
|---|---|
| InvoiceNo | STRING |
| StockCode | STRING |
| Description | STRING |
| Quantity | INT64 |
| InvoiceDate | STRING |
| UnitPrice | NUMERIC |
| CustomerID | STRING |
| Country | STRING |

Load `InvoiceDate` as text initially so malformed dates can be measured rather than silently rejected. The clean view converts it to `DATETIME`.

Do not publish the source workbook or customer-level extracts to GitHub. Publish only aggregated outputs used by the dashboard.

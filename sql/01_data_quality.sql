-- RetailPulse | 01_data_quality.sql
-- Replace `your-project.retailpulse` with your own project and dataset IDs.

SELECT
  COUNT(*) AS row_count,
  COUNT(DISTINCT InvoiceNo) AS distinct_invoices,
  COUNT(DISTINCT StockCode) AS distinct_products,
  COUNT(DISTINCT NULLIF(TRIM(CustomerID), '')) AS known_customers,
  COUNTIF(NULLIF(TRIM(CustomerID), '') IS NULL) AS missing_customer_id_rows,
  COUNTIF(NULLIF(TRIM(Description), '') IS NULL) AS missing_description_rows,
  COUNTIF(Quantity = 0) AS zero_quantity_rows,
  COUNTIF(Quantity < 0) AS negative_quantity_rows,
  COUNTIF(UnitPrice = 0) AS zero_price_rows,
  COUNTIF(UnitPrice < 0) AS negative_price_rows,
  COUNTIF(STARTS_WITH(UPPER(TRIM(InvoiceNo)), 'C')) AS cancellation_code_rows,
  COUNTIF(COALESCE(
    SAFE.PARSE_DATETIME('%m/%d/%Y %H:%M', InvoiceDate),
    SAFE.PARSE_DATETIME('%m/%d/%Y %H:%M:%S', InvoiceDate),
    SAFE.PARSE_DATETIME('%Y-%m-%d %H:%M:%S', InvoiceDate),
    SAFE.PARSE_DATETIME('%d/%m/%Y %H:%M', InvoiceDate)
  ) IS NULL) AS invalid_datetime_rows
FROM `your-project.retailpulse.online_retail_raw`;

-- Check whether cancellation markers and negative quantities agree.
SELECT
  STARTS_WITH(UPPER(TRIM(InvoiceNo)), 'C') AS invoice_starts_with_c,
  Quantity < 0 AS has_negative_quantity,
  COUNT(*) AS rows,
  SUM(ABS(Quantity * UnitPrice)) AS absolute_value
FROM `your-project.retailpulse.online_retail_raw`
GROUP BY 1, 2
ORDER BY 1, 2;

-- Inspect non-merchandise or irregular stock codes before making exclusions.
SELECT
  StockCode,
  ANY_VALUE(Description) AS example_description,
  COUNT(*) AS rows,
  SUM(Quantity * UnitPrice) AS signed_value
FROM `your-project.retailpulse.online_retail_raw`
GROUP BY StockCode
ORDER BY rows DESC
LIMIT 50;

-- Find exact duplicate rows; do not remove them until the result is documented.
SELECT
  InvoiceNo, StockCode, Description, Quantity, InvoiceDate,
  UnitPrice, CustomerID, Country,
  COUNT(*) AS copies
FROM `your-project.retailpulse.online_retail_raw`
GROUP BY 1, 2, 3, 4, 5, 6, 7, 8
HAVING COUNT(*) > 1
ORDER BY copies DESC;

-- RetailPulse | 02_clean_transactions.sql
-- Cleaning is conservative: suspicious records are flagged instead of silently deleted.

CREATE OR REPLACE VIEW `your-project.retailpulse.transactions_clean` AS
WITH standardized AS (
  SELECT
    UPPER(TRIM(InvoiceNo)) AS invoice_no,
    UPPER(TRIM(StockCode)) AS stock_code,
    NULLIF(TRIM(Description), '') AS product_description,
    Quantity AS quantity,
    COALESCE(
      SAFE.PARSE_DATETIME('%m/%d/%Y %H:%M', InvoiceDate),
      SAFE.PARSE_DATETIME('%m/%d/%Y %H:%M:%S', InvoiceDate),
      SAFE.PARSE_DATETIME('%Y-%m-%d %H:%M:%S', InvoiceDate),
      SAFE.PARSE_DATETIME('%d/%m/%Y %H:%M', InvoiceDate)
    ) AS invoice_datetime,
    UnitPrice AS unit_price,
    NULLIF(TRIM(CustomerID), '') AS customer_id,
    TRIM(Country) AS country
  FROM `your-project.retailpulse.online_retail_raw`
)
SELECT
  *,
  quantity * unit_price AS signed_line_value,
  ABS(quantity * unit_price) AS absolute_line_value,
  STARTS_WITH(invoice_no, 'C') OR quantity < 0 AS is_cancelled_or_returned,
  customer_id IS NULL AS is_anonymous_customer,
  product_description IS NULL AS is_missing_description,
  unit_price <= 0 AS is_nonpositive_price,
  invoice_datetime IS NULL AS is_invalid_datetime
FROM standardized;

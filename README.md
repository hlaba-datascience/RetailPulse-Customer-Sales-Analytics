# RetailPulse: Customer Growth & Revenue Recovery

An end-to-end retail analytics case study that identifies how an online retailer can increase repeat purchasing, recover revenue lost through cancellations, prioritize valuable customer segments, and focus product and country growth efforts.

## Business scenario

The leadership team of a UK-based online retailer wants a decision-ready view of customer and sales performance. Management needs to know:

1. What drives revenue, and when does demand peak?
2. How much revenue is associated with cancellations and returns?
3. Which customers and segments create the most value?
4. How well does the business retain new customer cohorts?
5. Which products and international markets deserve attention?

## Dataset

- Source: UCI Machine Learning Repository — Online Retail
- Period: 1 December 2010 to 9 December 2011
- Size: 541,909 transaction lines
- License: CC BY 4.0
- Source page: https://archive.ics.uci.edu/dataset/352/online+retail

The raw workbook is deliberately not committed to this repository. Download it from UCI and retain an unchanged copy in `data/raw/`.

## Tool stack

- **BigQuery SQL:** cleaning, validation, reusable views, KPI calculations, RFM segmentation, and cohort retention
- **Google Sheets:** QA log, KPI reconciliation, and a compact stakeholder decision sheet
- **Tableau Public:** interactive executive dashboard and analytical story
- **R:** optional statistical validation and deeper segment exploration
- **GitHub:** version control, documentation, SQL portfolio, and final case study

## Google Data Analytics workflow

| Phase | Project output |
|---|---|
| Ask | Business task, stakeholders, scope, and success measures |
| Prepare | Source assessment, data dictionary, provenance, and limitations |
| Process | Cleaning log, validation checks, and clean BigQuery view |
| Analyze | KPI, cancellation, cohort, RFM, product, and market analyses |
| Share | Tableau dashboard, executive summary, and presentation-ready visuals |
| Act | Prioritized recommendations, expected impact, and measurement plan |

## Headline metrics

- Net revenue
- Gross revenue and cancelled/returned value
- Cancellation rate by value and invoice
- Orders and active customers
- Average order value
- Repeat-customer rate
- Revenue per customer
- 30/60/90-day cohort retention
- Revenue concentration among top customers

## Planned dashboard pages

1. **Executive Overview** — KPIs, monthly trend, country and product contribution
2. **Customer Growth** — RFM segments, repeat rate, cohort retention, concentration
3. **Revenue Leakage** — cancellation trends, affected products, customers, and periods
4. **Product & Market Opportunities** — demand, basket contribution, countries, and seasonality

## Repository structure

```text
retailpulse/
├── README.md
├── project_brief.md
├── data/
│   └── README.md
├── sql/
│   ├── 01_data_quality.sql
│   └── 02_clean_transactions.sql
├── sheets/
├── tableau/
├── r/
└── images/
```

## Guardrails

- Revenue is calculated as `quantity * unit_price`.
- A cancellation is identified from an invoice number beginning with `C` or a negative quantity.
- Customer-level analysis excludes rows without a customer ID, but sales-level reporting retains valid anonymous purchases.
- The dataset contains selling price, not product cost. The project reports revenue—not profit.
- Product demand is observable, but stock-on-hand is not. The project will not claim true stockouts or inventory optimization.

## Status

Project design and BigQuery cleaning framework created. Next: download the source workbook, convert/upload it, run the QA queries, and record the baseline results.

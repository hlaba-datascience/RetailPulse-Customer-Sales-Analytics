# Project Brief

## Project title

**RetailPulse: Customer Growth & Revenue Recovery**

## Business task

Analyze transaction and customer behavior to show retail leadership where revenue comes from, where it leaks through cancellations, which customer groups should receive retention attention, and which products and countries provide defensible growth opportunities.

## Primary stakeholder

Head of E-commerce / Commercial Manager

## Supporting stakeholders

- Customer Relationship Management Manager
- Sales Manager
- Product/Merchandising Manager
- Finance Manager

## Decisions this analysis should support

- Which customer segments should receive retention, reactivation, or VIP treatment?
- Which cancellation patterns require operational investigation?
- Which products should be promoted, bundled, reviewed, or monitored?
- Which countries merit localized campaigns or commercial testing?
- When should campaigns and operational capacity be increased?

## SMART objective

Within the project period, create a reproducible BigQuery analysis and an interactive Tableau dashboard that quantify customer retention, revenue concentration, cancellation leakage, product demand, country performance, and seasonality across the full transaction history. Deliver three to five prioritized actions, each linked to a measurable KPI.

## Analytical questions

1. How do gross revenue, net revenue, orders, customers, and average order value change by month?
2. What percentage of invoice and transaction value is cancelled or returned?
3. Which products, customers, countries, and time periods contribute most to cancellation value?
4. What share of customers purchase more than once, and how much revenue do they generate?
5. Which RFM segments contribute the most revenue and exhibit the greatest reactivation opportunity?
6. How does retention change across customer acquisition cohorts?
7. How concentrated is revenue among the top 1%, 5%, 10%, and 20% of customers?
8. Which products and countries combine strong demand, broad customer reach, and sustainable repeat purchasing?

## Scope

### Included

- Transaction-level sales and cancellation analysis
- Customer behavior where `CustomerID` is available
- Product, country, and time analysis
- RFM segmentation and cohort retention
- Reproducible SQL and documented cleaning decisions

### Excluded

- Profit and margin analysis because cost data is unavailable
- True inventory/stockout analysis because stock levels are unavailable
- Marketing attribution because campaign and channel data are unavailable
- Causal claims about why cancellations occurred

## Success criteria

- All headline KPIs reconcile between BigQuery and the QA sheet.
- Cleaning decisions are recorded and quantified.
- Dashboard filters and definitions are understandable without verbal explanation.
- Every recommendation cites evidence and defines a follow-up KPI.
- GitHub documentation allows another analyst to reproduce the analysis.

## Recruiter-facing differentiators

- Separates gross, cancelled, and net commercial value instead of hiding returns.
- Uses cohort retention and RFM rather than stopping at descriptive sales totals.
- Explicitly distinguishes evidence from assumptions and avoids unsupported profit claims.
- Connects each insight to an owner, action, KPI, and measurement window.

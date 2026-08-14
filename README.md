# RetailPulse: Customer Growth & Revenue Recovery

An end-to-end retail analytics project examining sales performance, cancellations, customer behaviour, retention, RFM segments, products and international markets.

## Business problem

A UK-based online retailer needs a decision-ready view of its commercial performance. This project answers:

1. What drives revenue and when does demand peak?
2. How much sales value is lost through cancellations?
3. Which customers and RFM segments create the most value?
4. How effectively does the business retain new customers?
5. Which products and international markets deserve attention?

## Dashboard preview

### Executive Overview

![Executive Overview](images/01_Executive_Overview.png)

### Market and Product Performance

![Market and Product Performance](images/02_Market_Product_Performance.png)

### Customer Insights and Retention

![Customer Insights](images/03_Customer_Insights.png)

### Key Insights and Recommendations

![Business Recommendations](images/04_Business_Recommendations.png)

## Headline results

- Gross sales revenue: **£10.64M**
- Cancelled value: **£893.98K**
- Net revenue: **£9.75M**
- Completed orders: approximately **20K**
- Purchasing customers: **4,338**
- Average order value: **£533**
- Cancellation value rate: **8.40%**
- Repeat customers: **2,845**
- Repeat-customer rate: **65.6%**

## Key insights

- The United Kingdom generates most net revenue, creating substantial geographic concentration.
- Champions generate the largest share of customer revenue despite not being the largest customer segment.
- Hibernating customers form the largest RFM segment, presenting a major reactivation opportunity.
- Cancellation value represents 8.40% of gross sales and should be analysed by product, customer and month.
- Customer retention generally declines after the initial purchase, highlighting an opportunity to improve second-order conversion.
- The Netherlands, EIRE, Germany and France offer opportunities for international growth.

## Recommendations

1. Investigate the products, customers and months responsible for the highest cancellation value.
2. Protect Champions and repeat customers using personalised offers and loyalty campaigns.
3. Reactivate At Risk and Hibernating customers using targeted 30-, 60- and 90-day campaigns.
4. Maintain the UK customer base while testing focused growth campaigns in selected international markets.
5. Introduce post-purchase communication and second-order incentives to improve retention.

## Tools used

- **VS Code:** project organisation, coding, notebooks, SQL and Git commands
- **Python:** data inspection, cleaning, validation, feature engineering and analysis
- **Jupyter Notebook:** documented and reproducible analysis
- **pandas and NumPy:** data manipulation and calculations
- **Matplotlib and Seaborn:** exploratory visualisation and retention heatmap
- **Google BigQuery and SQL:** scalable querying, validation and analytical tables
- **Power Query:** data transformation and preparation for reporting
- **Power BI and DAX:** data modelling, KPI measures, interactive dashboards and business recommendations
- **Git and GitHub:** version control, documentation and portfolio publishing

## Dataset

- Source: UCI Machine Learning Repository — Online Retail
- Period: December 2010 to December 2011
- Original size: 541,909 transaction lines
- Licence: CC BY 4.0
- Source: https://archive.ics.uci.edu/dataset/352/online+retail

The original workbook is excluded from this repository. It can be downloaded from UCI and stored locally in `data/raw/`.

## Project workflow

1. Defined the business questions and success measures.
2. Inspected the Excel dataset in a Jupyter notebook.
3. Cleaned and validated the data using Python and pandas.
4. Engineered sales, cancellation and customer-analysis fields.
5. Created customer RFM segmentation and cohort-retention outputs.
6. Used BigQuery SQL for validation and analytical processing.
7. Imported prepared tables into Power BI.
8. Built relationships, Power Query transformations and DAX measures.
9. Created four interactive dashboard pages.
10. Converted analytical findings into business recommendations.
11. Published the completed project through Git and GitHub.

## Repository structure

```text
RetailPulse-Customer-Sales-Analytics/
├── data/
│   ├── README.md
│   └── exports/
├── images/
├── notebooks/
│   ├── 01_data_inspection.ipynb
│   └── 02_customer_cohort_analysis.ipynb
├── power bi/
│   └── RetailPulse_Executive_Dashboard.pbix
├── sql/
│   ├── 01_data_quality.sql
│   └── 02_clean_transactions.sql
├── .gitignore
├── project_brief.md
└── README.md


continue with:

```markdown
## Data limitations

- Revenue is calculated from quantity multiplied by unit price.
- The dataset provides selling price but not product cost; therefore, this project analyses revenue rather than profit.
- Customer analysis excludes transactions without a valid customer ID.
- Stock-on-hand information is unavailable, so the analysis does not claim true inventory optimisation.
- Extremely high country cancellation rates may reflect markets with low transaction volumes and should be interpreted carefully.

## Project status

**Completed.** The repository contains the Python notebooks, SQL scripts, analytical exports, Power BI dashboard, dashboard screenshots and business recommendations.

## Author

**Bubele Hlaba**  
BSc Mathematics and Statistics student | Aspiring Data Analyst  
[LinkedIn](https://www.linkedin.com/in/bubele-hlaba-1684763b6)
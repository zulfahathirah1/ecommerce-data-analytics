# E-Commerce Data Analytics & Business Insights

## Project Overview

This project analyses historical e-commerce transaction data to evaluate business performance, understand product demand, and identify customer purchasing behaviour.

Using SQL, PostgreSQL, and Power BI, the project aims to transform raw transaction data into meaningful business insights and actionable recommendations.

The analysis focuses on three key areas:
- **Market Performance** — Evaluate revenue contribution across different countries and markets.
- **Product Demand** — Identify top-performing products and analyse historical sales trends.
- **Customer Behaviour** — Understand customer spending patterns, purchase frequency, and repeat purchases.

The primary goal is to help business owners and management make informed, data-driven decisions.

## Dataset Information

**Dataset:** Online Retail

**Source:** [UCI Machine Learning Repository – Online Retail](https://archive.ics.uci.edu/dataset/352/online+retail)

**Original Dataset Size:** 541,909 records

**Dataset Period:** 1 December 2010 – 9 December 2011

**Business Context:**
The dataset contains historical transactions from a UK-based and registered non-store online retailer. The company mainly sells unique all-occasion gifts, and many of its customers are wholesalers.

**Dataset Structure:**
- InvoiceNo: Transaction identifier
- StockCode: Product identifier
- Description: Product name
- Quantity: Number of items per transaction
- InvoiceDate: Transaction date and time
- UnitPrice: Product price per unit (GBP)
- CustomerID: Customer identifier
- Country: Customer's country

**Data Preparation:**
- Original records: 541,909
- Exact duplicate records removed: 5,268
- Cleaned records: 536,641
- Missing CustomerID and Description values were retained where appropriate.
- Unusual transactions, cancellations and accounting adjustments were investigated and classified separately.

**Data Note:**
Although the UCI dataset documentation reports no missing values, the imported dataset contained missing CustomerID and Description values. Data quality findings in this project are based on direct investigation of the imported source file.

### Revenue Calculation

Revenue will be calculated using:

`Revenue = Quantity × UnitPrice`

Data quality issues such as missing customer identifiers, cancellations, returns, and unusual transactions will be investigated during the analysis.

## Technology Stack

| Technology | Purpose |
|---|---|
| SQL | Business analysis and data querying |
| PostgreSQL | Relational database management |
| Excel | Dataset inspection and supporting analysis |
| Power Query | Data transformation and preparation |
| Power BI | Interactive dashboard development |
| DAX | Business metrics and calculations |
| Git & GitHub | Version control and project documentation |

## Project Deliverables

The project will produce the following deliverables:

1. **SQL Analysis Files** — SQL queries covering market performance, product demand, and customer behaviour.
2. **Cleaned Dataset** — A prepared dataset suitable for business analysis and reporting.
3. **Power BI Dashboard** — Interactive dashboards presenting key business metrics and insights.
4. **Business Case Study** — Findings, business interpretations, and actionable recommendations.
5. **Project Documentation** — Documentation covering the project overview, methodology, data preparation, and key findings.

## Project Status

<escape>**Current Phase:** Project Foundation and Planning</escape>

The project is currently in the planning and setup stage. Data preparation, SQL analysis, and dashboard development will follow.

## Project Limitations

- The dataset covers only December 2010 to December 2011.
- Historical trends do not guarantee future business performance.
- Product costs and operating expenses are not available; therefore, revenue cannot be used to determine profitability.
- Missing CustomerID values limit customer-level analysis.
- Returns, cancellations, and unusual transactions require careful interpretation.
- Business recommendations will be based on historical transaction data and should not be treated as confirmed causal findings.
# Data Investigation & Cleaning Findings

## 1. Project Overview

This document records the findings, data quality issues, investigation results, and cleaning decisions identified during Phase 2 of the E-Commerce Data Analytics project.

The purpose of this investigation was to understand the dataset structure, identify unusual transactions, assess data quality, and prepare a reliable dataset for subsequent business analysis.

### Dataset Information

- **Dataset:** Online Retail
- **Source:** [UCI Machine Learning Repository](https://archive.ics.uci.edu/dataset/352/online+retail)
- **Original Records:** 541,909
- **Original Columns:** 8
- **Dataset Period:** 1 December 2010 – 9 December 2011
- **Business Context:** UK-based and registered non-store online retailer.
- **Business Model:** The company mainly sells unique all-occasion gifts, with many customers being wholesalers.

### Dataset Structure

| Column | Description |
|---|---|
| InvoiceNo | Unique transaction identifier |
| StockCode | Product identifier |
| Description | Product name |
| Quantity | Number of items per transaction |
| InvoiceDate | Transaction date and time |
| UnitPrice | Product price per unit (GBP) |
| CustomerID | Unique customer identifier |
| Country | Customer's country |

**Important:** Each row represents an invoice line item rather than an entire invoice. A single invoice may contain multiple products.

---

## 2. Initial Data Profiling

The initial investigation identified the following dataset characteristics:

| Metric | Result |
|---|---:|
| Total records | 541,909 |
| Unique invoices | 25,900 |
| Unique products | 4,070 |
| Unique customers | 4,372 |
| Total columns | 8 |

These results established the initial structure and scale of the dataset before cleaning.

---

## 3. Missing Values Investigation

The initial investigation identified missing values in two columns.

### Raw Dataset

| Column | Missing Records |
|---|---:|
| InvoiceNo | 0 |
| StockCode | 0 |
| Description | 1,454 |
| Quantity | 0 |
| InvoiceDate | 0 |
| UnitPrice | 0 |
| CustomerID | 135,080 |
| Country | 0 |

### Findings

- CustomerID contained 135,080 missing values.
- Description contained 1,454 missing values.
- Other columns had no missing values.
- No blank or whitespace-only values were found in StockCode, Description, CustomerID, or Country.

### Cleaning Decisions

- Records with missing CustomerID were retained because they may still contribute to market-level and product-level analysis.
- Records without CustomerID will be excluded from customer-level analysis where customer identification is required.
- Missing CustomerID values were not replaced with artificial customer identifiers.
- Records with missing Description were retained for further investigation and appropriate analytical filtering.

### After Deduplication

| Column | Missing Records |
|---|---:|
| Description | 1,454 |
| CustomerID | 135,037 |

The reduction in missing CustomerID records occurred during exact duplicate removal.

**Data Note:** The UCI dataset documentation reports no missing values. However, the imported source file contained missing CustomerID and Description values. This project reports the actual results obtained from direct SQL investigation of the imported file.

---

## 4. Duplicate Records Investigation

Exact duplicate records were identified by comparing all eight original source columns.

### Findings

| Metric | Result |
|---|---:|
| Original records | 541,909 |
| Distinct records | 536,641 |
| Duplicate groups | 4,879 |
| Extra duplicate rows | 5,268 |

The duplicate count was validated using the total record count and distinct record count.

### Cleaning Decisions

- Exact duplicate records were removed.
- The original staging table was preserved without modification.
- Deduplication was performed when creating the cleaned dataset.
- Records containing the same product or customer across different invoices were retained because they may represent legitimate repeat transactions.

---

## 5. Quantity Investigation

The Quantity column was investigated to identify positive, negative, and unusual transaction quantities.

### Initial Quantity Profile

| Quantity Type | Records |
|---|---:|
| Positive | 531,285 |
| Negative | 10,624 |
| Zero | 0 |

### Negative Quantity Investigation

Negative quantities were investigated using the InvoiceNo prefix.

| Invoice Prefix | Records | Total Quantity |
|---|---:|---:|
| Cancellation (C) | 9,288 | -277,574 |
| Non-cancellation | 1,336 | -206,957 |

The investigation of the 1,336 negative quantity records without a C prefix identified these characteristics:

- All records had UnitPrice equal to zero.
- All records had missing CustomerID.
- All records were associated with the UK.
- 862 records had missing Description.

Descriptions included terms such as:

- Damaged
- Damages
- Stock checking
- Thrown away
- Unsaleable or destroyed
- Wrongly coded
- Incorrect stock entry

### Findings

Negative quantities do not exclusively represent customer cancellations or returns.

Some records appear to represent inventory-related or operational adjustments based on their descriptions and transaction characteristics.

### Cleaning Decisions

- Negative quantities were retained.
- Cancellation records were classified separately.
- Non-cancellation negative quantity records with zero UnitPrice were retained as operational adjustment candidates.
- No blanket negative quantity removal was performed.

These operational classifications are interpretations based on available transaction descriptions and have not been independently verified against accounting records.

---

## 6. UnitPrice Investigation

The UnitPrice column was investigated to identify positive, zero, and negative prices.

### Initial UnitPrice Profile

| Price Type | Records |
|---|---:|
| Positive | 539,388 |
| Zero | 2,519 |
| Negative | 2 |

### 6.1 Negative UnitPrice

Two records were identified with negative UnitPrice.

| Attribute | Finding |
|---|---|
| StockCode | B |
| Description | Adjust bad debt |
| Quantity | 1 each |
| UnitPrice | -11,062.06 each |
| Total Value | -22,124.12 |
| CustomerID | Missing |
| Country | UK |

These records appear to represent bad debt accounting adjustments rather than ordinary product transactions.

**Decision:** Retain these records but classify them separately from ordinary product sales.

### 6.2 Zero UnitPrice

A total of 2,519 records had zero UnitPrice.

| Attribute | Records |
|---|---:|
| Total zero-price records | 2,519 |
| Positive Quantity | 1,183 |
| Negative Quantity | 1,336 |
| Missing Description | 1,454 |
| Missing CustomerID | 2,475 |

Further investigation identified:

- 44 positive quantity records with identified CustomerID.
- 37 records belonged to invoices containing other paid items.
- 7 records belonged to invoices without paid items.
- Some invoices contained high quantities despite having zero UnitPrice.

Descriptions included product names, Manual, PADS, and stock-related descriptions.

### Findings

Zero-price transactions cannot automatically be classified as promotional items or free gifts.

Some may represent adjustments, stock-related activities, or other transaction types.

**Decision:** Retain zero-price records and classify them separately from paid transactions.

---

## 7. Invoice Prefix Investigation

InvoiceNo prefixes were investigated to identify different transaction categories.

### Raw Dataset

| Invoice Type | Records | Unique Invoices |
|---|---:|---:|
| Regular | 532,618 | 22,061 |
| Cancellation (C) | 9,288 | 3,836 |
| Adjustment (A) | 3 | 3 |
| **Total** | **541,909** | **25,900** |

### Adjustment Invoice Investigation

Three adjustment records were identified.

| InvoiceNo | Description | UnitPrice |
|---|---|---:|
| A563185 | Adjust bad debt | 11,062.06 |
| A563186 | Adjust bad debt | -11,062.06 |
| A563187 | Adjust bad debt | -11,062.06 |

The combined adjustment value was -11,062.06.

### Findings

- C-prefixed invoices represent cancellations according to the dataset documentation.
- A-prefixed invoices were identified in the actual dataset and contained bad debt adjustments.
- Invoice prefix alone does not explain every unusual transaction.

### Cleaning Decisions

- Cancellation records were retained and classified.
- Adjustment records were retained and classified separately.
- Accounting adjustments were excluded from ordinary sales revenue calculations.

---

## 8. InvoiceDate Validation

The InvoiceDate column was checked for date validity and unexpected date ranges.

| Validation | Result |
|---|---|
| Earliest transaction | 2010-12-01 08:26 |
| Latest transaction | 2011-12-09 12:50 |
| Records outside expected period | 0 |

### Finding

All transaction dates fell within the expected dataset period.

### Cleaning Decision

No date-related exclusions were necessary.

---

## 9. StockCode Investigation

Non-numeric StockCode values were investigated to understand product identifier patterns.

### Examples

| StockCode | Records |
|---|---:|
| 85123A | 2,301 |
| 85099B | 2,156 |
| POST | 1,256 |
| 85099C | 957 |
| DOT | 710 |
| M | 566 |
| 84970S | 543 |

### Findings

- Several valid product codes contain alphabetic characters.
- Some codes such as POST, DOT, and M may represent services or special transaction types rather than ordinary products.
- Certain product codes were associated with multiple descriptions.

### Cleaning Decisions

- StockCode was retained as TEXT.
- Non-numeric StockCode values were not automatically removed.
- Special codes will be considered separately when defining ordinary product sales analysis criteria.

---

## 10. Unusually High Quantity Investigation

Records with Quantity greater than or equal to 1,000 were investigated.

A total of 128 records were identified.

### Examples

| InvoiceNo | Description | Quantity | UnitPrice |
|---|---|---:|---:|
| 581483 | PAPER CRAFT, LITTLE BIRDIE | 80,995 | 2.08 |
| 541431 | MEDIUM CERAMIC TOP STORAGE JAR | 74,215 | 1.04 |
| 578841 | 3D Paper Stickers | 12,540 | 0.00 |
| 573008 | WW2 Gliders | 4,800 | 0.21 |
| 554868 | Popcorn Holder | 4,300 | 0.72 |

### Findings

- Some high quantities may represent legitimate bulk purchases.
- Some records had zero UnitPrice.
- Some descriptions indicated stock-related or operational activities.
- Similar product and customer combinations appeared in different invoices, indicating possible repeat bulk orders.

### Cleaning Decisions

- High quantity records were retained.
- No arbitrary Quantity threshold was used to delete transactions.
- Unusually high quantities will be considered during product and customer analysis.

High quantities alone do not establish that a customer is a wholesaler.

---

## 11. Cleaned Dataset Creation

A separate cleaned table named `online_retail_cleaned` was created in PostgreSQL.

The cleaned table contains the original eight source columns and three additional fields.

### Additional Columns

| Column | Description |
|---|---|
| row_id | Unique row identifier |
| revenue | Calculated as Quantity multiplied by UnitPrice |
| invoice_type | Transaction classification |
| price_type | Price classification |

### Transaction Classification

**invoice_type**
- regular
- cancellation
- adjustment

**price_type**
- paid
- zero_price
- negative_price

These classifications support more accurate transaction analysis and revenue calculations.

---

## 12. Cleaned Dataset Validation

The cleaned dataset was validated after deduplication and classification.

| Validation | Result |
|---|---:|
| Cleaned records | 536,641 |
| Unique row_id | 536,641 |
| Minimum row_id | 1 |
| Maximum row_id | 536,641 |
| Incorrect revenue calculations | 0 |
| NULL revenue records | 0 |
| Invalid invoice dates | 0 |

### Cleaned Dataset Missing Values

| Column | Missing Records |
|---|---:|
| Description | 1,454 |
| CustomerID | 135,037 |
| Other original columns | 0 |

### Classification Results

| Invoice Type | Price Type | Records |
|---|---|---:|
| adjustment | negative_price | 2 |
| adjustment | paid | 1 |
| cancellation | paid | 9,251 |
| regular | paid | 524,873 |
| regular | zero_price | 2,514 |
| **Total** | | **536,641** |

The cleaned dataset contained no remaining exact duplicate records.

---

## 13. Negative Quantity Profile After Cleaning

Negative quantities were re-investigated after duplicate removal.

| Invoice Type | Price Type | Records | Total Quantity | Revenue |
|---|---|---:|---:|---:|
| cancellation | paid | 9,251 | -275,560 | -893,979.73 |
| regular | zero_price | 1,336 | -206,957 | 0.00 |

### Finding

Negative quantity records belong to two distinct categories:

1. Paid cancellation transactions.
2. Zero-price non-cancellation records, which may represent operational adjustments.

These categories should not be treated as identical transaction types.

---

## 14. Revenue Investigation and Validation

Revenue was calculated using:

`Quantity × UnitPrice`

### Revenue Profile

| Transaction Category | Records | Revenue (GBP) |
|---|---:|---:|
| Regular + Paid | 524,873 | 10,631,048.74 |
| Cancellation + Paid | 9,251 | -893,979.73 |
| Regular + Zero Price | 2,514 | 0.00 |
| Adjustment + Paid | 1 | 11,062.06 |
| Adjustment + Negative Price | 2 | -22,124.12 |

### Revenue Definitions Selected

**Gross Sales**

Revenue from regular paid transactions.

£10,631,048.74

**Cancellation Value**

Revenue impact from paid cancellation transactions.

-£893,979.73

**Net Sales Revenue**

Gross Sales plus Cancellation Value.

£9,737,069.01

Accounting adjustments and zero-price records are excluded from this selected net sales revenue definition.

### SQL Validation

The following values were independently calculated and validated using PostgreSQL:

| Metric | Validated Value |
|---|---:|
| Gross Sales | £10,631,048.74 |
| Cancellation Value | -£893,979.73 |
| Net Sales Revenue | £9,737,069.01 |

**Important:** Net sales revenue is not net profit. The dataset does not provide product costs, operating expenses, or other information required to calculate profitability.

---

## 15. Overall Data Cleaning Decisions

| Data Issue | Decision |
|---|---|
| Exact duplicate records | Removed |
| Missing CustomerID | Retained |
| Missing Description | Retained |
| Negative Quantity | Retained and classified |
| Zero UnitPrice | Retained and classified |
| Negative UnitPrice | Retained and classified |
| Cancellation transactions | Retained and classified |
| Accounting adjustments | Retained and classified |
| Alphanumeric StockCode | Retained |
| Unusually high Quantity | Retained and investigated |
| Invalid dates | No invalid records identified |

### Data Cleaning Principle

Unusual records should not be automatically deleted without understanding their potential business meaning.

The investigation prioritised preserving source data, identifying transaction patterns, and applying appropriate classifications.

---

## 16. Project Limitations

The following limitations were identified:

1. The dataset covers only December 2010 to December 2011.
2. Missing CustomerID values limit customer-level analysis.
3. Product costs and operating expenses are unavailable, preventing profit calculations.
4. Transaction descriptions do not independently verify accounting classifications.
5. Historical transaction patterns do not guarantee future business performance.
6. Zero-price and unusual transactions require separate interpretation.
7. High transaction quantities do not independently confirm wholesale customer status.

---

## 17. Phase 2 Summary

Phase 2: Data Investigation and Cleaning has been completed.

### Completed Activities

- Imported the original dataset into PostgreSQL.
- Investigated dataset structure and record counts.
- Profiled missing values.
- Identified and removed exact duplicates.
- Investigated negative and unusual quantities.
- Investigated zero and negative UnitPrice values.
- Investigated invoice prefixes and adjustment transactions.
- Validated transaction dates.
- Investigated StockCode patterns.
- Investigated unusually high quantities.
- Created the cleaned dataset.
- Added transaction and price classifications.
- Calculated revenue.
- Validated cleaned dataset quality and revenue calculations.

**Final Dataset Statistics**

| Metric | Result |
|---|---:|
| Original records | 541,909 |
| Duplicate rows removed | 5,268 |
| Final cleaned records | 536,641 |
| Original columns | 8 |
| Additional columns | 3 |

**Next Phase:** Phase 3 – Exploratory Data Analysis (EDA) and Business Analysis using SQL.

The next phase will focus on three analytical pillars:

1. Market Performance
2. Product Demand
3. Customer Behaviour
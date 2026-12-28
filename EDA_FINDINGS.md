# Exploratory Data Analysis (EDA) Findings

## 1. Market Performance Analysis

### 1.1 Revenue Performance by Country

**Key Findings:**

- The United Kingdom is the dominant market, contributing approximately 83.99% of total net sales revenue.
- The Netherlands, EIRE, Germany, and France are among the highest-performing international markets.
- The business relies heavily on the UK market, indicating potential revenue concentration risk.

**Business Recommendations:**

- Maintain the UK market as the primary revenue source.
- Explore opportunities to expand international market revenue.
- Monitor revenue concentration to reduce dependency on a single market.

### 1.2 Customer and Revenue Distribution

**Key Findings:**

- The UK has the largest identified customer base, with 3,950 customers.
- EIRE generates approximately £262,993 in net revenue from only 3 identified customers.
- The Netherlands generates approximately £284,662 from 9 identified customers.
- Germany and France have larger identified customer bases than the Netherlands and EIRE, but lower average revenue per customer.

**Business Recommendations:**

- Prioritise customer retention in markets with significant revenue contributions.
- Investigate purchasing behaviour in EIRE and the Netherlands.
- Explore opportunities to increase customer spending in markets such as Germany and France.

**Limitation:**

Average revenue per customer does not represent individual customer spending patterns. A small number of high-value customers may significantly influence the average.

### 1.3 Monthly Revenue Trends

**Key Findings:**

- November 2011 recorded the highest monthly net sales revenue at approximately £1.46 million.
- Revenue increased significantly from September to November 2011.
- February and April 2011 recorded relatively lower monthly revenue.
- December 2011 recorded lower revenue because the dataset only covers transactions until 9 December 2011.

**Business Recommendations:**

- Investigate the factors contributing to the revenue increase between September and November.
- Use historical monthly trends to support inventory and sales campaign planning.
- Avoid comparing partial December 2011 revenue directly with complete months.

### 1.4 International Market Performance

**Key Findings:**

- International markets demonstrate different monthly revenue patterns.
- The Netherlands experienced a significant revenue decline in July 2011, followed by a recovery in August.
- EIRE recorded strong revenue in July and September but experienced a decline in August.
- France recorded stronger gross sales in October 2011.
- Australia experienced considerable monthly revenue fluctuations.

**Business Recommendations:**

- Evaluate each international market individually instead of applying the same strategy across all markets.
- Investigate significant revenue fluctuations.
- Identify markets with consistent growth potential before allocating additional business resources.

### 1.5 Gross Sales and Cancellation Analysis

**Key Findings:**

- Total gross sales amounted to approximately £10.63 million.
- Cancellations reduced revenue by approximately £893,979.73.
- Net sales revenue amounted to approximately £9.74 million.
- Cancellation value represented approximately 8.41% of gross sales.
- Cancellation patterns varied across international markets and months.

**Business Recommendations:**

- Investigate cancellation patterns by country, month, product, and customer.
- Identify recurring cancellation patterns and potential operational issues.
- Explore opportunities to reduce cancellations while maintaining customer experience.

### 1.6 Invoice Volume and Average Invoice Value

**Key Findings:**

- Revenue performance is influenced by both invoice volume and average gross revenue per invoice.
- The Netherlands experienced a significant decline in July 2011, with only one paid regular invoice recorded.
- Australia recorded a substantial decline in average invoice value in April 2011.
- France generated higher gross sales in October than September despite recording fewer invoices.

**Business Recommendations:**

- Monitor invoice volume and average invoice value together.
- Explore opportunities to increase transaction volume in markets with low invoice activity.
- Consider product bundles and complementary product recommendations to improve average invoice value.

## 2. Overall Market Performance Conclusion

The business is heavily dependent on the United Kingdom market, which contributes approximately 84% of total net sales revenue. International markets such as the Netherlands, EIRE, and Australia generate relatively high average revenue per identified customer, although their smaller customer bases require further investigation.

Monthly revenue fluctuations are influenced by both transaction volume and average invoice value, while cancellations further reduce net sales revenue.

The business should focus on maintaining its UK market position, retaining valuable customer accounts, exploring international growth opportunities, and investigating cancellation patterns.

## 3. Data Limitations

- The dataset covers transactions from December 2010 to 9 December 2011.
- Product costs and operating expenses are unavailable; therefore, revenue cannot be used to determine profitability.
- CustomerID is missing in 135,037 cleaned records, limiting customer-level analysis.
- Average revenue per customer only includes customers with identified CustomerID values.
- Monthly revenue trends do not establish the causes of revenue changes.
- Markets with small customer bases or invoice volumes may produce unstable averages.
- Historical performance does not guarantee future business performance.
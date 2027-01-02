# Exploratory Data Analysis (EDA) Findings

# 1. Market Performance Analysis

## 1.1 Revenue Performance by Country

### Key Findings

- The United Kingdom is the dominant market, contributing approximately 83.99% of total net sales revenue.
- The Netherlands, EIRE, Germany, and France are among the highest-performing international markets.
- The business relies heavily on the UK market, indicating potential revenue concentration risk.

### Business Recommendations

- Maintain the UK market as the primary revenue source.
- Explore opportunities to expand international market revenue.
- Monitor revenue concentration to reduce dependency on a single market.

## 1.2 Customer and Revenue Distribution

### Key Findings

- The UK has the largest identified customer base, with 3,950 customers.
- EIRE generates approximately £262,993 in net revenue from only 3 identified customers.
- The Netherlands generates approximately £284,662 from 9 identified customers.
- Germany and France have larger identified customer bases than the Netherlands and EIRE, but lower average revenue per identified customer.

### Business Recommendations

- Prioritise customer retention in markets with significant revenue contributions.
- Investigate purchasing behaviour in EIRE and the Netherlands.
- Explore opportunities to increase customer spending in markets such as Germany and France.

### Limitation

Average revenue per identified customer does not represent individual customer spending patterns. A small number of high-value customers may significantly influence the average.

## 1.3 Monthly Revenue Trends

### Key Findings

- November 2011 recorded the highest monthly net sales revenue at approximately £1.46 million.
- Revenue increased significantly from September to November 2011.
- February and April 2011 recorded relatively lower monthly revenue.
- December 2011 recorded lower revenue because the dataset only covers transactions until 9 December 2011.

### Business Recommendations

- Investigate the factors contributing to the revenue increase between September and November.
- Use historical monthly trends to support inventory and sales campaign planning.
- Avoid comparing partial December 2011 revenue directly with complete months.

## 1.4 International Market Performance

### Key Findings

- International markets demonstrate different monthly revenue patterns.
- The Netherlands experienced a significant revenue decline in July 2011, followed by a recovery in August.
- EIRE recorded strong revenue in July and September but experienced a decline in August.
- France recorded stronger gross sales in October 2011.
- Australia experienced considerable monthly revenue fluctuations.

### Business Recommendations

- Evaluate each international market individually instead of applying the same strategy across all markets.
- Investigate significant revenue fluctuations.
- Identify markets with consistent growth potential before allocating additional business resources.

## 1.5 Gross Sales and Cancellation Analysis

### Key Findings

- Total gross sales amounted to approximately £10.63 million.
- Cancellations reduced revenue by approximately £893,979.73.
- Net sales revenue amounted to approximately £9.74 million.
- Cancellation value represented approximately 8.41% of gross sales.
- Cancellation patterns varied across international markets and months.

### Business Recommendations

- Investigate cancellation patterns by country, month, product, and customer.
- Identify recurring cancellation patterns and potential operational issues.
- Explore opportunities to reduce cancellations while maintaining customer experience.

## 1.6 Invoice Volume and Average Invoice Value

### Key Findings

- Revenue performance is influenced by both invoice volume and average gross revenue per invoice.
- The Netherlands experienced a significant decline in July 2011, with only one paid regular invoice recorded.
- Australia recorded a substantial decline in average invoice value in April 2011.
- France generated higher gross sales in October than September despite recording fewer invoices.

### Business Recommendations

- Monitor invoice volume and average invoice value together.
- Explore opportunities to increase transaction volume in markets with low invoice activity.
- Consider product bundles and complementary product recommendations to improve average invoice value.

## 1.7 Overall Market Performance Conclusion

The business is heavily dependent on the United Kingdom market, which contributes approximately 84% of total net sales revenue. International markets such as the Netherlands, EIRE, and Australia generate relatively high average revenue per identified customer, although their smaller customer bases require further investigation.

Monthly revenue fluctuations are influenced by both transaction volume and average invoice value, while cancellations further reduce net sales revenue.

The business should focus on maintaining its UK market position, retaining valuable customer accounts, exploring international growth opportunities, and investigating cancellation patterns.

## 1.8 Market Performance Limitations

- The dataset covers transactions from December 2010 to 9 December 2011.
- Product costs and operating expenses are unavailable; therefore, revenue cannot be used to determine profitability.
- CustomerID is missing in 135,037 cleaned records, limiting customer-level analysis.
- Average revenue per customer only includes customers with identified CustomerID values.
- Monthly revenue trends do not establish the causes of revenue changes.
- Markets with small customer bases or invoice volumes may produce unstable averages.
- Historical performance does not guarantee future business performance.

# 2. Product Demand Analysis

## 2.1 Analysis Objectives

This analysis evaluates product sales performance and historical demand patterns to identify:

- Best-selling products based on sales quantity.
- Top revenue-generating products.
- Products with strong sales volume and revenue performance.
- Monthly product demand patterns and changes over time.
- Products with high cancellation quantities and rates.
- Product performance differences across markets.

The analysis focuses on regular paid transactions. Special transaction codes and non-product charges are excluded where appropriate to ensure that ordinary product performance is evaluated more accurately.

## 2.2 Top-Selling Products

The analysis identified the products with the highest total sales quantity using regular paid transactions.

### Key Findings

The top five products from the global top-selling product ranking were:

| Product | Stock Code | Quantity Sold |
|---|---|---:|
| PAPER CRAFT, LITTLE BIRDIE | 23843 | 80,995 |
| MEDIUM CERAMIC TOP STORAGE JAR | 23166 | 78,033 |
| WORLD WAR 2 GLIDERS ASSTD DESIGNS | 84077 | 54,951 |
| JUMBO BAG RED RETROSPOT | 85099B | 48,371 |
| WHITE HANGING HEART T-LIGHT HOLDER | 85123A | 37,580 |

- PAPER CRAFT, LITTLE BIRDIE recorded the highest sales quantity at 80,995 units.
- MEDIUM CERAMIC TOP STORAGE JAR ranked second with 78,033 units.
- The difference between the two products was 2,962 units.

### Business Insights

High sales volume indicates strong recorded purchasing activity. However, high quantity does not necessarily translate into high revenue or profitability.

Businesses should investigate whether high-volume products generate consistent demand across multiple invoices or are heavily influenced by a small number of large transactions.

## 2.3 Top Revenue-Generating Products

This analysis identified products contributing the highest sales revenue from regular paid transactions.

### Key Findings

The initial top 10 revenue ranking included both ordinary products and non-product charges:

| Product | Stock Code | Revenue |
|---|---|---:|
| DOTCOM POSTAGE | DOT | £206,248.77 |
| REGENCY CAKESTAND 3 TIER | 22423 | £174,156.54 |
| PAPER CRAFT, LITTLE BIRDIE | 23843 | £168,469.60 |
| WHITE HANGING HEART T-LIGHT HOLDER | 85123A | £104,284.24 |
| PARTY BUNTING | 47566 | £99,445.23 |
| JUMBO BAG RED RETROSPOT | 85099B | £94,159.81 |
| MEDIUM CERAMIC TOP STORAGE JAR | 23166 | £81,700.92 |
| POSTAGE | POST | £78,101.88 |
| Manual | M | £77,750.27 |
| RABBIT NIGHT LIGHT | 23084 | £66,870.03 |

DOTCOM POSTAGE, POSTAGE and Manual are non-product charges. They were excluded from subsequent ordinary product performance comparisons.

### Business Insights

- REGENCY CAKESTAND 3 TIER generated £174,156.54, making it the highest revenue-generating ordinary product in the initial ranking after excluding non-product charges.
- PAPER CRAFT, LITTLE BIRDIE appeared in both the quantity and revenue rankings.
- WORLD WAR 2 GLIDERS ranked third by quantity but did not appear in the top 10 revenue-generating products.

This demonstrates that product sales volume and revenue contribution can differ significantly.

## 2.4 Product Performance Comparison

Product performance was compared using three metrics:

- Total Quantity Sold
- Total Revenue
- Average Selling Price (ASP)

ASP was calculated by dividing total revenue by total quantity sold.

### Key Findings

The following table shows the top 10 ordinary products ranked by revenue, excluding non-product charges.

| Product | Quantity | Revenue | ASP |
|---|---:|---:|---:|
| REGENCY CAKESTAND 3 TIER | 13,851 | £174,156.54 | £12.57 |
| PAPER CRAFT, LITTLE BIRDIE | 80,995 | £168,469.60 | £2.08 |
| WHITE HANGING HEART T-LIGHT HOLDER | 37,580 | £104,284.24 | £2.77 |
| PARTY BUNTING | 18,283 | £99,445.23 | £5.44 |
| JUMBO BAG RED RETROSPOT | 48,371 | £94,159.81 | £1.95 |
| MEDIUM CERAMIC TOP STORAGE JAR | 78,033 | £81,700.92 | £1.05 |
| RABBIT NIGHT LIGHT | 30,739 | £66,870.03 | £2.18 |
| PAPER CHAIN KIT 50'S CHRISTMAS | 19,329 | £64,875.59 | £3.36 |
| ASSORTED COLOUR BIRD ORNAMENT | 36,362 | £58,927.62 | £1.62 |
| CHILLI LIGHTS | 10,302 | £54,096.36 | £5.25 |

### Business Insights

- REGENCY CAKESTAND 3 TIER generated the highest revenue with an ASP of £12.57.
- PAPER CRAFT, LITTLE BIRDIE recorded the highest quantity but had a lower ASP of £2.08.
- MEDIUM CERAMIC TOP STORAGE JAR recorded high sales volume but a relatively low ASP of £1.05.
- PARTY BUNTING and CHILLI LIGHTS achieved relatively high ASPs compared with several higher-volume products.

These findings show that products can contribute to revenue through different combinations of sales volume and selling price.

ASP should not be interpreted as profit margin because product costs and operating expenses are not available.

## 2.5 Monthly Product Demand

Monthly product demand was analysed to understand how product sales quantities changed over time.

### Key Findings

Several products demonstrated different demand patterns:

**PAPER CRAFT, LITTLE BIRDIE (23843)**

- Recorded 80,995 units in a single invoice.
- The transaction occurred on 9 December 2011.
- The entire recorded sales quantity came from one invoice.

**MEDIUM CERAMIC TOP STORAGE JAR (23166)**

- Recorded 78,033 units in total.
- 74,215 units were recorded in a single invoice in January 2011.
- This represented approximately 95.1% of its total recorded quantity.
- Subsequent monthly quantities were considerably lower.

The sales quantities of both products were heavily concentrated in individual invoices. This highlights the importance of examining invoice-level distribution alongside total product sales when evaluating demand.

**ASSORTED FLOWER COLOUR LEIS (84212)**

- Recorded sales across multiple months and invoices.
- June 2011 was its highest-demand month, with 1,741 units across 19 invoices.
- Monthly demand fluctuated throughout the observation period.

### Business Insights

Some products achieved high total quantities because of unusually large transactions rather than consistent recurring demand.

Businesses should therefore evaluate both total sales quantity and invoice distribution before making inventory replenishment decisions.

Products with demand distributed across multiple invoices may provide stronger evidence of recurring purchasing activity than products dominated by a single large transaction.

## 2.6 Product Demand Trends

Monthly demand trends were further examined using month-over-month (MoM) quantity changes.

A calendar month series was used to include months without recorded sales. This prevents the analysis from comparing a month against the previous available sales month instead of the actual previous calendar month.

### Key Findings

**ASSORTED FLOWER COLOUR LEIS (84212)**

- Recorded recurring sales across the observation period.
- Demand fluctuated considerably.
- June 2011 recorded the highest monthly quantity at 1,741 units.
- No consistent month-over-month growth pattern was observed.

**MEDIUM CERAMIC TOP STORAGE JAR (23166)**

- January 2011 recorded an unusually high quantity of 74,215 units.
- Subsequent months recorded substantially lower quantities.
- Monthly demand varied, with some months recording no qualifying sales.

**SMALL CHINESE STYLE SCISSOR (16014)**

- Monthly sales quantities fluctuated significantly.
- Some months recorded very low quantities, while other months recorded considerably higher quantities.
- Large MoM percentage changes were partly influenced by low quantities in the preceding month.

### Business Insights

- Businesses should not interpret a single high-growth month as evidence of a sustained upward trend.
- Absolute sales quantity should be considered alongside percentage changes.
- Products with fluctuating demand may require closer inventory monitoring.
- Months with zero recorded sales should be investigated before assuming that the product has no market demand.

December 2011 only contains transactions through 9 December. Therefore, it is a partial month and should not be directly compared with complete months.

## 2.7 Product Cancellation Analysis

Product cancellations were analysed using cancellation transactions with paid prices.

The analysis examined cancellation quantities, cancellation revenue and cancellation rates relative to regular paid sales quantities.

### Key Findings

Products with the highest cancellation quantities included:

| Product | Stock Code | Cancelled Quantity |
|---|---|---:|
| PAPER CRAFT, LITTLE BIRDIE | 23843 | -80,995 |
| MEDIUM CERAMIC TOP STORAGE JAR | 23166 | -74,494 |
| ROTATING SILVER ANGELS T-LIGHT HOLDER | 84347 | -9,376 |
| FAIRY CAKE FLANNEL ASSORTED COLOUR | 21108 | -3,150 |
| WHITE HANGING HEART T-LIGHT HOLDER | 85123A | -2,578 |

The following products recorded the highest cancellation-to-sales quantity ratios:

| Product | Regular Quantity | Cancelled Quantity | Cancellation Rate |
|---|---:|---:|---:|
| JUMBO BAG VINTAGE DOILEY | 144 | 590 | 409.72% |
| GIN AND TONIC DIET METAL SIGN | 498 | 2,030 | 407.63% |
| LUNCH BAG RED SPOTTY | 200 | 574 | 287.00% |
| COLOURED GLASS STAR T-LIGHT HOLDER | 1,012 | 1,228 | 121.34% |
| PAPER CRAFT, LITTLE BIRDIE | 80,995 | 80,995 | 100.00% |
| ROTATING SILVER ANGELS T-LIGHT HLDR | 9,461 | 9,376 | 99.10% |
| MEDIUM CERAMIC TOP STORAGE JAR | 78,033 | 74,494 | 95.46% |

The cancellation rate was calculated using the absolute value of cancelled quantity divided by regular sales quantity.

### Business Insights

- PAPER CRAFT, LITTLE BIRDIE and MEDIUM CERAMIC TOP STORAGE JAR recorded substantial cancellation quantities.
- Some products had cancellation rates above 100%, meaning their recorded cancellation quantities exceeded their regular sales quantities in the dataset.
- Products with small regular sales quantities can have unusually high cancellation rates.

Businesses should investigate products with high cancellation quantities and rates to identify possible issues involving customer orders, product descriptions, stock availability or transaction handling.

However, cancellation records were aggregated by product and were not matched individually to original sales invoices. These ratios should therefore be interpreted as aggregate comparisons rather than exact probabilities of an order being cancelled.

## 2.8 Product Performance by Market

Product performance was compared across countries to identify differences in product demand and revenue contribution.

The analysis ranked the top five products by quantity and revenue within each country.

### Key Findings

**United Kingdom**

- The total recorded sales quantity of PAPER CRAFT, LITTLE BIRDIE came entirely from the UK market, with 80,995 units.
- MEDIUM CERAMIC TOP STORAGE JAR ranked second with 77,036 units.

**Australia**

- MINI PAINT SET VINTAGE recorded the highest quantity at 2,952 units.
- RABBIT NIGHT LIGHT generated the highest revenue among the listed top-performing products at £3,375.84.

**France**

- RABBIT NIGHT LIGHT recorded the highest quantity at 4,024 units.
- It also generated the highest revenue among the listed top-performing products at £7,277.20.

**Netherlands**

- RABBIT NIGHT LIGHT recorded the highest quantity at 4,801 units.
- It generated £9,568.48 in revenue.

**Japan**

- RABBIT NIGHT LIGHT recorded the highest quantity at 3,408 units.
- It generated £6,100.32 in revenue.

**Germany**

- ROUND SNACK BOXES SET OF 4 WOODLAND recorded the highest quantity at 1,221 units.
- REGENCY CAKESTAND 3 TIER generated the highest revenue at £9,061.95.

**EIRE**

- PACK OF 72 RETROSPOT CAKE CASES recorded the highest quantity at 1,800 units.
- REGENCY CAKESTAND 3 TIER generated the highest revenue at £7,793.25.

**Sweden**

- MINI PAINT SET VINTAGE recorded the highest quantity at 2,916 units.
- WORLD WAR 2 GLIDERS ASSTD DESIGNS ranked second with 2,304 units.

### Business Insights

- Product sales patterns differ across markets.
- RABBIT NIGHT LIGHT performed strongly in Australia, France, Japan and the Netherlands.
- REGENCY CAKESTAND 3 TIER generated strong revenue in Germany and EIRE.
- Products with the highest sales quantity are not necessarily the highest revenue-generating products in each market.

Businesses could use these findings to develop market-specific product promotions, inventory planning and product assortment strategies.

However, these rankings describe historical sales performance and do not establish the reasons behind customer preferences.

## 2.9 Business Recommendations

Based on the product demand analysis, the following recommendations are proposed:

**1. Prioritise inventory monitoring for consistently demanded products**

Products with sales distributed across multiple invoices should be monitored to support stock availability and replenishment planning.

**2. Investigate unusually large transactions**

Products such as PAPER CRAFT, LITTLE BIRDIE and MEDIUM CERAMIC TOP STORAGE JAR recorded a large proportion of their total sales quantity in a single invoice.

Businesses should investigate whether these transactions represent exceptional bulk purchases before using their historical quantities as normal inventory demand estimates.

**3. Develop product-specific pricing and promotion strategies**

Products with high revenue and relatively high ASP may require different promotional strategies from products that rely on high sales volume and lower selling prices.

**4. Investigate products with high cancellation activity**

Products with high cancellation quantities or cancellation-to-sales ratios should be reviewed to identify possible operational or customer-order issues.

**5. Consider market-specific product strategies**

Products with strong performance in particular countries could be prioritised for targeted promotions and market-specific inventory planning.

**6. Monitor fluctuating demand**

Products with unstable monthly sales quantities should be monitored carefully. Businesses should consider both absolute demand and monthly percentage changes before making inventory decisions.

## 2.10 Product Demand Limitations

- The dataset covers transactions from December 2010 to 9 December 2011, providing only approximately one year of historical data.
- December 2011 is incomplete and should not be treated as a full month.
- Large transactions can significantly influence product sales rankings and monthly demand patterns.
- Cancellation quantities are aggregated and are not individually matched to original sales transactions.
- Cancellation-to-sales quantity ratios above 100% do not necessarily indicate an error because cancellation records may relate to transactions from different periods.
- Average Selling Price does not represent profit margin because product costs and operating expenses are unavailable.
- Historical sales patterns do not guarantee future demand.
- The analysis identifies observed patterns but does not establish the causes of customer purchasing behaviour or cancellations.
- The dataset includes wholesale customers, but individual transactions cannot be reliably classified as wholesale purchases based on quantity alone.

# Phase 3.3: Customer Behaviour Analysis

## 3.3.1 Customer Purchase Overview

The customer purchase overview was conducted to understand the overall purchasing activity and revenue contribution of identified customers.

The analysis included regular paid transactions with non-null CustomerID.

**Key Findings:**

| Metric | Result |
|---|---:|
| Identified customers | 4,338 |
| Unique regular paid invoices | 18,532 |
| Total revenue | £8,887,208.89 |
| Average invoices per customer | 4.27 |
| Average revenue per invoice | £479.56 |
| Average revenue per customer | £2,048.69 |

**Interpretation:**

- A total of 4,338 identified customers generated £8,887,208.89 in revenue.
- These customers recorded 18,532 unique regular paid invoices.
- On average, each identified customer made approximately 4.27 purchases during the dataset period.
- Average revenue per invoice was £479.56, while average accumulated revenue per customer was £2,048.69.

These figures provide an overview of customer purchasing activity and revenue contribution within the observation period.

## 3.3.2 Repeat vs One-Time Customers

Customers were classified according to their number of unique regular paid invoices.

- One-time customers: Customers with exactly one invoice.
- Repeat customers: Customers with more than one invoice.

**Key Findings:**

| Customer Type | Customers | Percentage |
|---|---:|---:|
| Repeat customers | 2,845 | 65.58% |
| One-time customers | 1,493 | 34.42% |
| **Total** | **4,338** | **100%** |

**Interpretation:**

- Repeat customers represented 65.58% of identified customers.
- One-time customers accounted for 34.42%.
- The majority of identified customers made more than one purchase during the dataset period.
- However, 1,493 one-time customers represent a potential opportunity for customer retention and reactivation.

**Business Recommendations:**

- Maintain engagement with repeat customers through loyalty programmes and customer retention initiatives.
- Consider targeted promotions to encourage one-time customers to make additional purchases.

## 3.3.3 Customer Purchase Frequency

Customers were grouped according to their number of unique invoices to understand purchasing frequency.

The following categories were applied:

- One-time customer: 1 invoice.
- Low-frequency repeat: 2–5 invoices.
- Medium-frequency repeat: 6–10 invoices.
- High-frequency repeat: More than 10 invoices.

**Key Findings:**

| Customer Type | Customers | Percentage |
|---|---:|---:|
| Low-frequency repeat | 1,973 | 45.48% |
| One-time customer | 1,493 | 34.42% |
| Medium-frequency repeat | 535 | 12.33% |
| High-frequency repeat | 337 | 7.77% |
| **Total** | **4,338** | **100%** |

**Interpretation:**

- Low-frequency repeat customers represented the largest segment, accounting for 45.48% of identified customers.
- One-time customers represented 34.42%, indicating an opportunity to encourage additional purchases.
- Medium-frequency repeat customers accounted for 12.33%.
- High-frequency repeat customers represented only 7.77% of identified customers.

**Business Recommendations:**

- Encourage one-time customers to make a second purchase through targeted promotions.
- Develop loyalty initiatives to increase purchase frequency among low-frequency repeat customers.
- Maintain engagement with medium-frequency and high-frequency customers through relevant product recommendations and retention strategies.

## 3.3.4 Customer Spending Analysis

Customer spending was analysed by calculating total spending, purchase frequency and average spending per invoice for each identified customer.

**Examples of Customer Spending:**

| Customer ID | Total Spending (£) | Invoices | Average per Invoice (£) |
|---|---:|---:|---:|
| 14646 | 280,206.02 | 73 | 3,838.44 |
| 18102 | 259,657.30 | 60 | 4,327.62 |
| 17450 | 194,390.79 | 46 | 4,225.89 |
| 16446 | 168,472.50 | 2 | 84,236.25 |
| 14911 | 143,711.17 | 201 | 714.98 |

**Interpretation:**

- Customer 14646 recorded the highest total spending among the customers shown, contributing £280,206.02 across 73 invoices.
- Customer 14911 recorded 201 invoices, demonstrating high purchase frequency, but had a lower average invoice value of £714.98.
- Customer 16446 generated £168,472.50 from only two invoices, resulting in an average invoice value of £84,236.25.
- These results demonstrate that customer spending and purchase frequency represent different purchasing behaviours.

A customer with high total spending does not necessarily have the highest purchase frequency, while a customer with fewer invoices may still generate substantial revenue.

## 3.3.5 Top Valuable Customers

The top 10 customers were ranked based on total spending to identify customers contributing the highest revenue.

**Key Findings:**

| Rank | Customer ID | Total Spending (£) | Invoices | Average per Invoice (£) |
|---:|---|---:|---:|---:|
| 1 | 14646 | 280,206.02 | 73 | 3,838.44 |
| 2 | 18102 | 259,657.30 | 60 | 4,327.62 |
| 3 | 17450 | 194,390.79 | 46 | 4,225.89 |
| 4 | 16446 | 168,472.50 | 2 | 84,236.25 |
| 5 | 14911 | 143,711.17 | 201 | 714.98 |
| 6 | 12415 | 124,914.53 | 21 | 5,948.31 |
| 7 | 14156 | 117,210.08 | 55 | 2,131.09 |
| 8 | 17511 | 91,062.38 | 31 | 2,937.50 |
| 9 | 16029 | 80,850.84 | 63 | 1,283.35 |
| 10 | 12346 | 77,183.60 | 1 | 77,183.60 |

**Interpretation:**

- Customer 14646 ranked first, contributing £280,206.02 in total spending.
- Customer 18102 ranked second with £259,657.30.
- Customer 14911 recorded the highest purchase frequency among the top 10 customers, with 201 invoices.
- Customer 12346 generated £77,183.60 from a single invoice, demonstrating that a customer can rank highly in total spending despite having low purchase frequency.
- Customer 16446 also recorded substantial total spending despite having only two invoices.

**Business Recommendations:**

- Prioritise customer retention initiatives for customers contributing high total revenue.
- Consider personalised rewards and loyalty programmes for frequent purchasers.
- Monitor customers with high average invoice values because their revenue contribution may be concentrated in relatively few transactions.

## 3.3.6 Customer Segmentation

Customer segmentation was conducted using two dimensions:

1. **Monetary Value:** Total spending per customer.
2. **Purchase Frequency:** Number of unique invoices per customer.

Median values were used as thresholds to classify customers into four segments.

**Segmentation Thresholds:**

| Metric | Median | High | Low |
|---|---:|---|---|
| Total spending | £668.57 | Above £668.57 | £668.57 or below |
| Total invoices | 2 | More than 2 invoices | 2 invoices or fewer |

**Key Findings:**

| Customer Segment | Customers | Percentage |
|---|---:|---:|
| Low-value occasional | 1,884 | 43.43% |
| High-value frequent | 1,725 | 39.76% |
| High-value occasional | 444 | 10.24% |
| Low-value frequent | 285 | 6.57% |
| **Total** | **4,338** | **100%** |

**Interpretation:**

- Low-value occasional customers represented the largest segment, accounting for 43.43% of identified customers.
- High-value frequent customers represented 39.76%, indicating a substantial group of customers with both relatively high spending and frequent purchases.
- High-value occasional customers accounted for 10.24%. Although they purchased less frequently, their total spending was relatively high.
- Low-value frequent customers represented 6.57%. These customers purchased frequently but generated relatively low accumulated spending.

**Business Recommendations:**

- **Low-value occasional customers:** Encourage repeat purchases through targeted promotions and relevant product recommendations.
- **High-value frequent customers:** Prioritise retention through loyalty programmes, personalised rewards and exclusive offers.
- **High-value occasional customers:** Encourage more frequent purchases through follow-up campaigns and complementary product recommendations.
- **Low-value frequent customers:** Explore product bundles and cross-selling opportunities to increase average invoice value.

The median-based segmentation provides a relative comparison of customer spending and purchase frequency within the dataset. It does not represent a universal definition of customer value.

## Overall Customer Behaviour Findings

The customer behaviour analysis identified several important purchasing patterns:

1. Most identified customers made repeat purchases, representing 65.58% of the customer base.
2. Low-frequency repeat customers formed the largest purchase-frequency category.
3. Customer spending varied considerably, with some customers generating substantial revenue from relatively few invoices.
4. The top 10 customers contributed different levels of revenue and demonstrated different purchasing frequencies.
5. Median-based segmentation identified a substantial group of high-value frequent customers, representing 39.76% of identified customers.

**Overall Business Recommendations:**

- Strengthen retention strategies for high-value frequent customers.
- Encourage one-time and low-frequency customers to make additional purchases.
- Explore opportunities to increase average invoice value through complementary products and product bundles.
- Monitor customer spending and purchasing frequency to identify changes in customer behaviour.

**Analysis Limitations:**

- Customer-level analysis includes only regular paid transactions with non-null CustomerID.
- Customers without CustomerID are excluded and therefore are not represented in customer-level metrics.
- Purchase frequency is measured using unique invoice numbers rather than individual product lines.
- The dataset covers December 2010 to 9 December 2011. One-time customers cannot automatically be classified as churned or inactive customers.
- Median-based customer segments are relative to the observed dataset and do not establish future customer value.
- Revenue represents sales revenue, not profit, as product costs and operating expenses are unavailable.
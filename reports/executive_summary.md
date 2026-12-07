# Executive Summary

## Retail and E-commerce Performance Analysis

**Prepared for:** Head of Sales / Customer Relationship Management (CRM)  
**Analysis period:** December 2009 – December 2011  
**Data source:** UCI Online Retail II Dataset

### 1. Business Problem

The business needs better visibility into its sales performance, customer purchasing behaviour, product contribution and geographical markets. Without structured analysis, management may struggle to identify valuable customers, understand revenue trends and prioritise market opportunities.

This project uses historical retail transaction data to provide evidence-based insights that can support sales planning, customer retention and inventory management.

### 2. Project Objectives

The analysis aimed to:

- Evaluate overall revenue and sales performance.
- Identify top-performing products and geographical markets.
- Examine customer purchasing behaviour.
- Segment customers using RFM analysis.
- Use SQL and statistical methods to support business decisions.

### 3. Data and Methodology

The analysis used the UCI Online Retail II dataset, containing over one million transaction records covering December 2009 to December 2011.

Python and pandas were used for data cleaning, preparation and exploratory analysis. SQLite was used to perform structured queries, aggregations, joins and window-function analysis.

Customer segmentation was conducted using Recency, Frequency and Monetary (RFM) measures. The Kruskal-Wallis test was applied to compare monetary value distributions across the resulting customer segments.

The analysis retained returns and cancellations when calculating net revenue. Five negative-price adjustment records were excluded from ordinary sales revenue. Missing customer identifiers were excluded from customer-level analysis.

### 4. Key Findings

**Overall revenue performance**

The business generated approximately **£19.01 million in net revenue** during the observation period, across 53,628 distinct invoice numbers.

**Geographical performance**

The United Kingdom generated approximately **£16.14 million**, representing about 84.9% of total revenue. EIRE and the Netherlands were the next largest markets.

**Monthly performance**

November 2011 recorded the highest monthly revenue at approximately **£1.46 million**. December 2011 recorded lower revenue, but the dataset only covers transactions through 9 December, making it an incomplete month.

**Product performance**

REGENCY CAKESTAND 3 TIER was the highest-revenue physical product, generating approximately **£314,045**. Postage-related stock codes were excluded from this physical-product comparison.

**Customer performance**

RFM analysis identified five customer segments. Champions represented approximately 21.9% of identified customers but contributed approximately 60.1% of identified customer revenue.

The Kruskal-Wallis test found statistically significant differences in monetary value distributions across the RFM segments (H = 3657.79, p < 0.001). However, monetary value was also used to construct the segments, so this result must be interpreted cautiously.

### 5. Business Recommendations

1. **Customer retention:** Prioritise retention programmes for Champions and Loyal Customers because they contribute substantial revenue.
2. **Customer re-engagement:** Develop targeted campaigns for At Risk customers to encourage repeat purchasing.
3. **Market development:** Maintain the strong UK market while investigating opportunities in other geographical markets.
4. **Inventory planning:** Use historical monthly revenue and product performance to inform stock planning and seasonal preparation.
5. **Data quality:** Improve customer identification during transactions to strengthen future customer analysis and reporting.

### 6. Limitations

- The dataset represents historical transactions from 2009–2011 and may not reflect current market conditions.
- Missing customer identifiers limit the completeness of customer-level analysis.
- The dataset does not provide product costs or operating expenses; therefore, revenue should not be interpreted as profit.
- December 2011 is incomplete.
- The statistical test compares segments partly defined using monetary value and does not establish causation.

### 7. Conclusion

The analysis provides management with a structured view of historical revenue performance, product contribution, geographical markets and customer purchasing behaviour.

The findings highlight the importance of customer retention, effective inventory planning, improved data quality and continued monitoring of market performance. These insights provide a foundation for more informed sales and CRM decisions.

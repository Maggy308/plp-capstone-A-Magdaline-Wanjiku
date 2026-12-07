# Retail and E-commerce Performance Analysis

## 1. Project Overview

This project analyses the UCI Online Retail II dataset to evaluate retail sales performance, product contribution, country performance and customer purchasing behaviour.

The objective is to transform raw transactional data into actionable business insights that can support sales planning, customer retention and business decision-making.

**Project Track:** Track A – Retail and E-commerce Performance  
**Period Covered:** December 2009 – December 2011  
**Dataset:** Online Retail II  
**Primary Stakeholder:** Head of Sales / CRM

## 2. Business Problem

The business needs better visibility into its sales performance, customer purchasing patterns, product contribution and market performance.

This project uses data analytics to identify sales trends, high-performing products, valuable customer segments and opportunities for business improvement.

## 3. Project Objectives

- Evaluate overall revenue and transaction performance.
- Identify top-performing products.
- Compare revenue across countries.
- Analyse customer purchasing behaviour.
- Segment customers using RFM analysis.
- Apply statistical testing to explore differences between customer segments.
- Develop evidence-based business recommendations.

## 4. Dataset Description

The project uses the **Online Retail II** dataset from the UCI Machine Learning Repository.

The original dataset contains 1,067,371 transaction records and eight variables.

Key variables include:

- Invoice
- StockCode
- Description
- Quantity
- InvoiceDate
- Price
- Customer ID
- Country

**Dataset source:** [UCI Machine Learning Repository – Online Retail II](https://archive.ics.uci.edu/dataset/502/online+retail+ii)

**Citation:** Chen, D. (2019). Online Retail II [Dataset]. UCI Machine Learning Repository. https://doi.org/10.24432/C5CG6D

## 5. Tools and Technologies

| Tool                   | Purpose                              |
| ---------------------- | ------------------------------------ |
| Python                 | Data cleaning and analysis           |
| Pandas and NumPy       | Data manipulation                    |
| Matplotlib and Seaborn | Data visualisation                   |
| SciPy                  | Statistical testing                  |
| SQLite                 | Database management and SQL analysis |
| Power BI               | Interactive dashboard                |
| Excel                  | Stakeholder reporting                |
| Jupyter Notebook       | Analysis documentation               |

## 6. Project Structure

```text
retail-analysis/
│
├── data/
│   ├── raw/
│   ├── processed/
│   └── README.md
│
├── src/
│   └── cleaning.py
│
├── notebooks/
│   ├── 01_cleaning.ipynb
│   ├── 02_eda.ipynb
│   └── 03_analysis.ipynb
│
├── sql/
│   └── queries.sql
│
├── reports/
│   ├── executive_summary.pdf
│   ├── retail_performance_dashboard.pdf
│   ├── retail_performance_dashboard.pbix
│   ├── retail_performance_presentation.pdf
│   └── stakeholder_summary.xlsx
│
├── requirements.txt
└── README.md
```

## 7. Data Preparation

The cleaning process involved:

- Converting transaction dates into datetime format.
- Recovering missing product descriptions using StockCode.
- Removing exact duplicate records.
- Identifying missing customer identifiers.
- Flagging cancellations and negative quantities.
- Identifying zero-price and negative-price records.

The final cleaned dataset contained **1,033,036 records**.

Missing customer identifiers were retained for overall sales analysis but excluded from customer-level segmentation.

## 8. Analysis Performed

### Exploratory Data Analysis

- Monthly revenue trends.
- Top-performing products.
- Country-level revenue performance.
- Customer purchasing patterns.

### Customer Segmentation

Customers were analysed using Recency, Frequency and Monetary (RFM) measures.

The resulting segments included:

- Champions
- Loyal Customers
- At Risk
- New Customers
- Others

### SQL Analysis

SQL was used to investigate:

- Revenue by country.
- Monthly revenue.
- Top-performing products.
- High-value customers.
- Product rankings by country using window functions.
- Country performance using JOIN operations.

### Statistical Analysis

The Kruskal-Wallis test was used to examine differences in monetary values across the five RFM segments.

## 9. Key Findings

- Total net revenue was approximately **£19.01 million**.
- A total of **53,628 invoice references** were recorded.
- The analysis identified **5,942 customers** with available customer IDs.
- The United Kingdom contributed approximately **84.9% of total revenue**.
- November 2011 recorded the highest monthly revenue at approximately **£1.46 million**.
- REGENCY CAKESTAND 3 TIER was the leading physical product by revenue.
- Champions represented approximately **21.9% of identified customers** and contributed approximately **60.1% of identified customer revenue**.

## 10. Business Recommendations

1. Strengthen customer loyalty programmes to retain high-value customers.
2. Develop targeted campaigns to re-engage at-risk customers.
3. Maintain the strong UK market while evaluating international growth opportunities.
4. Promote high-performing products using historical sales trends.
5. Improve customer information collection to reduce missing customer identifiers.

## 11. Limitations

- The dataset represents historical transactions from 2009 to 2011.
- Some transactions have missing Customer IDs.
- The dataset does not contain product cost information; therefore, profitability could not be calculated.
- December 2011 is incomplete because the dataset ends on 9 December.
- The statistical comparison of RFM monetary values is partly expected because monetary value contributes to the construction of the RFM segments.

## 12. How to Run the Project

1. Clone or download this repository.
2. Install the required Python libraries:

```bash
pip install -r requirements.txt
```

3. Obtain the Online Retail II dataset from the UCI Machine Learning Repository.
4. Place the dataset in the appropriate raw data folder.
5. Run the notebooks in order:
   - `01_cleaning.ipynb`
   - `02_eda.ipynb`
   - `03_analysis.ipynb`

6. Open the Power BI `.pbix` file to explore the interactive dashboard.

## 13. Project Deliverables

The `reports/` folder contains:

- Executive summary PDF.
- Power BI dashboard PDF.
- Editable Power BI dashboard.
- Presentation PDF.
- Stakeholder summary Excel workbook.

---

**Project Focus:** Using data analytics, SQL, statistical methods and visualisation to transform retail transaction data into actionable business insights.


## Final Presentation

The recorded presentation for my PLP Data Analytics Capstone Track A is available below.

[Watch the Final Capstone Presentation](https://github.com/Maggy308/plp-capstone-A-Magdaline-Wanjiku/releases/tag/v1.0)


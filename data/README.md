# Data Documentation

## 1. Dataset Information

**Dataset Name:** Online Retail II

**Source:** UCI Machine Learning Repository

**Dataset ID:** 502

**Creator:** Daqing Chen

**Official Dataset URL:** https://archive.ics.uci.edu/dataset/502/online+retail+ii

**DOI:** https://doi.org/10.24432/C5CG6D

**Licence:** Creative Commons Attribution 4.0 International (CC BY 4.0)

**Date Accessed:** 2 December 2026

## 2. Dataset Description

The Online Retail II dataset contains transaction records from a UK-based, registered, non-store online retailer.

The records cover the period from 1 December 2009 to 9 December 2011.

The retailer primarily sells giftware, and its customer base includes wholesalers.

The dataset contains approximately 1,067,371 transaction records.

### Dataset Fields

Field | Description
InvoiceNo | Unique transaction identifier
StockCode | Product identifier
Description | Product description
Quantity | Number of items purchased
InvoiceDate | Transaction date and time
UnitPrice | Price per unit in sterling
CustomerID | Customer identifier
Country | Customer's country

## 3. Licence and Attribution

The dataset is distributed under the Creative Commons Attribution 4.0 International (CC BY 4.0) licence.

The dataset may be shared and adapted, provided appropriate credit is given.

**Citation:**

Chen, D. (2012). Online Retail II [Dataset].
UCI Machine Learning Repository.
https://doi.org/10.24432/C5CG6D

## 4. Data Storage

The project uses the following data organisation:

- `data/raw/`: Stores the original, unmodified dataset.
- `data/processed/`: Stores cleaned and transformed datasets.

The original dataset will be preserved to maintain data integrity and allow the cleaning process to be reproduced.

The Excel workbook is approximately 43.5 MB according to UCI, below the assignment's 50 MB threshold.

## 5. Ethics and Privacy Statement

### Personal and Potentially Identifying Fields

The CustomerID field is a unique customer identifier and may allow customer-level records to be linked.

InvoiceNo is also a transaction identifier that can link individual purchase records.

Transaction dates, quantities, prices and country information may reveal purchasing patterns when combined.

The dataset does not provide customer names, email addresses or telephone numbers in its documented fields.

### Privacy Protection Measures

The project will:

1. Pseudonymise CustomerID values in customer-level analytical outputs.
2. Avoid publishing original customer identifiers.
3. Present customer behaviour using aggregated segments.
4. Avoid publishing individual transaction histories.
5. Use aggregated results in dashboards and stakeholder reports.
6. Preserve the original dataset separately from processed analytical data.

### Responsible Data Use

The dataset will be used strictly for educational and analytical purposes.

No attempt will be made to identify individual customers.

Published findings will focus on overall retail performance, product trends, customer segments and geographical patterns rather than identifiable individuals.

# Data Documentation

## 1. Dataset Information

**Dataset Name:** Online Retail II

**Source:** UCI Machine Learning Repository

**Dataset ID:** 502

**Creator:** Daqing Chen

**Official Dataset URL:** https://archive.ics.uci.edu/dataset/502/online+retail+ii

**DOI:** https://doi.org/10.24432/C5CG6D

**Licence:** Creative Commons Attribution 4.0 International (CC BY 4.0)

**Date Accessed:** 2 December 2026

## 2. Dataset Description

The Online Retail II dataset contains transaction records from a UK-based, registered, non-store online retailer.

The records cover the period from 1 December 2009 to 9 December 2011.

The retailer primarily sells giftware, and its customer base includes wholesalers.

The dataset contains approximately 1,067,371 transaction records.
- Invoice numbers beginning with 'C' indicate cancellations,
  according to the official UCI dataset documentation.

### Dataset Fields

| Field       | Description                |
| ----------- | -------------------------- |
| InvoiceNo   | Transaction identifier     |
| StockCode   | Product identifier         |
| Description | Product description        |
| Quantity    | Number of items purchased  |
| InvoiceDate | Transaction date and time  |
| UnitPrice   | Price per unit in sterling |
| CustomerID  | Customer identifier        |
| Country     | Customer's country         |

## 3. Licence and Attribution

The dataset is distributed under the Creative Commons Attribution 4.0 International (CC BY 4.0) licence.

The dataset may be shared and adapted, provided appropriate credit is given.

**Citation:**

Chen, D. (2012). Online Retail II [Dataset]. UCI Machine Learning Repository.

https://doi.org/10.24432/C5CG6D

## 4. Data Storage

The project uses the following data organisation:

- `data/raw/`: Stores the original, unmodified dataset.
- `data/processed/`: Stores cleaned and transformed datasets.

The original dataset will be preserved to maintain data integrity and allow the cleaning process to be reproduced.

The original Excel workbook is approximately 43.5 MB according to UCI.

## 5. Ethics and Privacy Statement

### Personal and Potentially Identifying Fields

- CustomerID is a unique customer identifier.
- InvoiceNo identifies individual transactions.
- Transaction dates, quantities, prices and country information may reveal purchasing patterns when combined.

The documented dataset fields do not include customer names, email addresses or telephone numbers.

### Privacy Protection Measures

The project will:

1. Avoid publishing original customer identifiers.
2. Use pseudonymised customer identifiers where customer-level analysis is necessary.
3. Present customer behaviour using aggregated segments.
4. Avoid publishing individual transaction histories.
5. Use aggregated results in dashboards and stakeholder reports.
6. Preserve the original dataset separately from processed analytical data.

### Responsible Data Use

The dataset will be used for educational and analytical purposes.

No attempt will be made to identify individual customers.

Published findings will focus on overall retail performance, product trends, customer segments and geographical patterns rather than identifiable individuals.

## ETL Decisions


### Decision 1 — Standardizing Date Formats

Problem:  
The raw transactional dataset contained inconsistent date formats such as "01/10/2023", "2023-01-10", and "10-Jan-2023". These inconsistent formats make it difficult to perform time-based analysis in a data warehouse.

Resolution:  
All dates were converted into a standard ISO format (YYYY-MM-DD). A separate date dimension table (dim_date) was created to store structured attributes such as month and year, which simplifies analytical queries.


### Decision 2 — Handling NULL Values

Problem:  
Some records in the raw dataset contained NULL values in fields such as product category or store information. This could lead to incomplete reporting and incorrect aggregations.

Resolution:  
During the ETL process, missing values were cleaned by either replacing them with appropriate default values or removing incomplete records where necessary. Only validated and complete data was inserted into the warehouse tables.


### Decision 3 — Fixing Category Case Inconsistency

Problem:  
The product category field had inconsistent casing in the raw data such as "electronics", "Electronics", and "ELECTRONICS". This could cause grouping errors in analytical queries.

Resolution:  
All category values were standardized to consistent capitalization (e.g., "Electronics", "Clothing", "Groceries") before loading the data into the dim_product table. This ensures accurate aggregation during reporting.

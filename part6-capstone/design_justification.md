## Storage Systems

To meet the four system goals, multiple storage systems are used, each optimized for a specific purpose. For real-time patient records and transactional operations, an OLTP database such as PostgreSQL is used. This ensures fast and reliable updates when doctors access or modify patient data. For storing raw and large-scale data such as ICU vitals, logs, and doctor notes, a Data Lake is used. This allows the system to handle structured, semi-structured, and unstructured data efficiently.

For reporting and analytics, a Data Warehouse is used to store cleaned and structured data. This enables fast execution of queries for generating monthly reports such as bed occupancy and department costs. For enabling natural language queries by doctors, a Vector Database is used. Patient records and notes are converted into embeddings and stored as vectors, allowing semantic search and accurate retrieval of relevant medical history.

Together, these systems ensure scalability, flexibility, and performance across different use cases.

## OLTP vs OLAP Boundary

The OLTP system includes the operational database where real-time patient data is stored and updated. This includes activities such as recording treatments, updating patient records, and capturing ICU vitals in real time. These operations require high consistency and low latency.

The OLAP system begins when data is extracted from the OLTP system and moved into the Data Lake and Data Warehouse through ETL pipelines. The Data Warehouse is used for analytical queries, reporting, and business intelligence. This separation ensures that heavy analytical queries do not impact the performance of transactional systems.

Thus, the boundary between OLTP and OLAP lies at the ETL pipeline, where operational data is transformed and loaded into analytical storage systems.

## Trade-offs

One major trade-off in this architecture is the increased system complexity due to the use of multiple storage systems. Managing a Data Lake, Data Warehouse, OLTP database, and Vector Database requires additional infrastructure, maintenance, and expertise.

To mitigate this, the system can adopt a unified data platform or Data Lakehouse approach, which combines the features of both data lakes and data warehouses. Additionally, using managed cloud services can reduce operational overhead and simplify maintenance. Proper monitoring and automation tools can further help in managing data pipelines efficiently.

Despite the complexity, this architecture provides better scalability, flexibility, and performance, making it suitable for a modern AI-powered healthcare system.

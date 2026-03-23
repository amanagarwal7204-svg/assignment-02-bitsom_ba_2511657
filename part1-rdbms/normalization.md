\## Anomaly Analysis



\### Insert Anomaly



In the dataset, product information is stored together with order data. 

This means a new product cannot be inserted into the system unless an order exists for that product.



For example, the columns `product\_id`, `product\_name`, `category`, and `unit\_price` appear only when an order is recorded. 

Looking at row 1 of the dataset (order\_id = ORD1027), product information is stored together with the order. 

If the company introduces a new product that has not yet been ordered, there is no way to store that product in the table without creating a fake order.



Columns involved:

\- product\_id

\- product\_name

\- category

\- unit\_price



---



\### Update Anomaly



Customer information is repeated across many rows in the dataset. 

For example, customer\_id `CUST001` appears in multiple rows such as:



\- Row 1 (order\_id = ORD1027)

\- Row 4 (order\_id = ORD1002)

\- Row 7 (order\_id = ORD1037)



In each of these rows, the columns `customer\_name`, `customer\_email`, and `customer\_city` are repeated.



If the customer moves from \*\*Mumbai to Pune\*\*, the value in the column `customer\_city` must be updated in every row where that customer appears. 

If one row is missed during the update, the database will contain inconsistent information for the same customer.



Columns involved:

\- customer\_id

\- customer\_name

\- customer\_email

\- customer\_city



---



\### Delete Anomaly



Deleting a row representing an order may remove important product information from the database.



For example, if a product appears only in one order row and that order is deleted, all information about that product will be lost. 

This includes the columns:



\- product\_id

\- product\_name

\- category

\- unit\_price



For instance, if an order such as `ORD1042` is the only order containing a particular product and that row is deleted, the database will no longer contain any record of that product.



This means deleting an order unintentionally deletes product information as well.



## Normalization Justification

While keeping all data in a single table may seem simpler at first, it creates several serious issues in practice. In the given dataset, customer, product, and order details are all stored together, leading to repeated data across multiple rows. For example, the same customer information appears multiple times for each order they place, which increases redundancy.

This redundancy leads to update anomalies. If a customer changes their city, the update must be made in multiple rows, increasing the risk of inconsistency. Similarly, insert anomalies occur because new products or customers cannot be added without an associated order. Delete anomalies are also a concern, as deleting an order may result in the loss of important product or customer information.

By normalizing the data into separate tables such as customers, products, orders, and order_items, we eliminate redundancy and ensure data consistency. Each entity is stored only once, and relationships are maintained using foreign keys.

Therefore, normalization is not over-engineering but a necessary step to ensure data integrity, scalability, and maintainability in a real-world system.




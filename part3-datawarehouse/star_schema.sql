-- ============================================
-- STAR SCHEMA DESIGN FOR RETAIL DATA WAREHOUSE
-- ============================================


-- ===============================
-- DIMENSION TABLE: DATE
-- ===============================

CREATE TABLE dim_date (
    date_id INT PRIMARY KEY,
    full_date DATE NOT NULL,
    month INT NOT NULL,
    month_name VARCHAR(20),
    year INT
);


INSERT INTO dim_date VALUES
(1,'2023-01-10',1,'January',2023),
(2,'2023-01-15',1,'January',2023),
(3,'2023-02-05',2,'February',2023),
(4,'2023-02-18',2,'February',2023),
(5,'2023-03-02',3,'March',2023);



-- ===============================
-- DIMENSION TABLE: PRODUCT
-- ===============================

CREATE TABLE dim_product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50)
);

INSERT INTO dim_product VALUES
(101,'Laptop','Electronics'),
(102,'Smartphone','Electronics'),
(103,'T-Shirt','Clothing'),
(104,'Jeans','Clothing'),
(105,'Rice Bag','Groceries');



-- ===============================
-- DIMENSION TABLE: STORE
-- ===============================

CREATE TABLE dim_store (
    store_id INT PRIMARY KEY,
    store_name VARCHAR(100),
    city VARCHAR(50)
);

INSERT INTO dim_store VALUES
(201,'Mumbai Central Store','Mumbai'),
(202,'Delhi Mega Store','Delhi'),
(203,'Bangalore Super Store','Bangalore');



-- ===============================
-- FACT TABLE: SALES
-- ===============================

CREATE TABLE fact_sales (
    sales_id INT PRIMARY KEY,
    date_id INT,
    product_id INT,
    store_id INT,
    quantity INT,
    revenue DECIMAL(10,2),

    FOREIGN KEY (date_id) REFERENCES dim_date(date_id),
    FOREIGN KEY (product_id) REFERENCES dim_product(product_id),
    FOREIGN KEY (store_id) REFERENCES dim_store(store_id)
);


-- Insert cleaned sample data (10 rows)

INSERT INTO fact_sales VALUES
(1,1,101,201,1,55000),
(2,2,102,202,2,50000),
(3,3,103,203,3,3000),
(4,3,104,201,2,4000),
(5,4,105,202,5,2500),
(6,5,101,203,1,55000),
(7,2,103,201,4,4000),
(8,4,102,202,1,25000),
(9,5,105,203,6,3000),
(10,1,104,201,3,6000);

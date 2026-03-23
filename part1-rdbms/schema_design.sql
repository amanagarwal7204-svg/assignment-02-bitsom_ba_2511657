
-- PART 1: RELATIONAL DATABASE DESIGN
-- Schema normalized to Third Normal Form (3NF)



-- CUSTOMERS TABLE

CREATE TABLE customers (
    customer_id VARCHAR(10) PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    customer_email VARCHAR(100) NOT NULL,
    customer_city VARCHAR(50) NOT NULL
);

INSERT INTO customers VALUES
('C001','Rohan Mehta','rohan@gmail.com','Mumbai'),
('C002','Priya Sharma','priya@gmail.com','Delhi'),
('C003','Amit Verma','amit@gmail.com','Bangalore'),
('C004','Sneha Kapoor','sneha@gmail.com','Pune'),
('C005','Vikram Singh','vikram@gmail.com','Mumbai');



-- PRODUCTS TABLE


CREATE TABLE products (
    product_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL
);

INSERT INTO products VALUES
('P001','Laptop','Electronics',55000),
('P002','Smartphone','Electronics',25000),
('P003','Desk Chair','Furniture',8500),
('P004','Notebook','Stationery',120),
('P005','Headphones','Electronics',3200);



-- SALES REPRESENTATIVES TABLE


CREATE TABLE sales_reps (
    sales_rep_id VARCHAR(10) PRIMARY KEY,
    sales_rep_name VARCHAR(100) NOT NULL,
    sales_rep_email VARCHAR(100) NOT NULL,
    office_address VARCHAR(200) NOT NULL
);

INSERT INTO sales_reps VALUES
('SR01','Deepak Joshi','deepak@company.com','Mumbai HQ, Nariman Point, Mumbai - 400021'),
('SR02','Anita Desai','anita@company.com','Delhi Office, Connaught Place, New Delhi - 110001'),
('SR03','Ravi Kumar','ravi@company.com','South Zone, MG Road, Bangalore - 560001'),
('SR04','Karan Shah','karan@company.com','Ahmedabad Office'),
('SR05','Meera Nair','meera@company.com','Chennai Office');



-- ORDERS TABLE


CREATE TABLE orders (
    order_id VARCHAR(10) PRIMARY KEY,
    order_date DATE NOT NULL,
    customer_id VARCHAR(10),
    sales_rep_id VARCHAR(10),
    
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (sales_rep_id) REFERENCES sales_reps(sales_rep_id)
);

INSERT INTO orders VALUES
('ORD1001','2023-01-10','C001','SR01'),
('ORD1002','2023-01-17','C002','SR02'),
('ORD1003','2023-02-05','C003','SR03'),
('ORD1004','2023-03-12','C004','SR01'),
('ORD1005','2023-04-20','C005','SR02');



-- ORDER ITEMS TABLE


CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id VARCHAR(10),
    product_id VARCHAR(10),
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
('ORD1001','P001',1,55000),
('ORD1002','P004',5,120),
('ORD1003','P003',2,8500),
('ORD1004','P005',3,3200),
('ORD1005','P002',1,25000);


-- ======================================================
-- END OF SCHEMA DESIGN
-- ======================================================

------------------------- 1) CREATE DATABASE -------------------------
CREATE DATABASE SERA;
USE SERA;

------------------------- 2) CREATE SCHEMA -------------------------
CREATE SCHEMA SERA;
------------------------- 3) DIMENSION TABLES -------------------------
-- Categories
CREATE TABLE SERA.Categories (
Category_id INT IDENTITY(1000 , 1) PRIMARY KEY,
Category_name VARCHAR(60) NOT NULL,
Description VARCHAR(100) NOT NULL
);

-- Products
CREATE TABLE SERA.Products (
Product_id INT IDENTITY(1000 , 1) PRIMARY KEY, 
Product_name VARCHAR(60) NOT NULL,
Size VARCHAR(60) NOT NULL, 
Color VARCHAR(60) NOT NULL,
Salary DECIMAL(10,2) NOT NULL,
Category_id INT,
FOREIGN KEY (Category_id) REFERENCES SERA.Categories(Category_id)
);
-- Traders 
CREATE TABLE SERA.Traders (
Trader_id INT IDENTITY(1000 , 1) PRIMARY KEY,
Trader_Name VARCHAR(60) NOT NULL,
Segment VARCHAR(20) NOT NULL,
Phone VARCHAR(14) NOT NULL,
Email VARCHAR(60) UNIQUE NOT NULL,
City VARCHAR(60) NOT NULL,
Join_Date DATE NULL,
);

-- Customers
CREATE TABLE SERA.Customers (
Customer_id INT IDENTITY(1000 , 1) PRIMARY KEY,
Customer_name VARCHAR(70) NOT NULL,
Customer_Segment VARCHAR(20) NOT NULL,
Phone VARCHAR(14) NOT NULL,
Email VARCHAR(60) NOT NULL,
City VARCHAR(60) NULL
);

-- Factory
CREATE TABLE SERA.Factory(
Factory_id INT IDENTITY(1000 , 1) PRIMARY KEY,
Factory_name VARCHAR(60) NOT NULL,
Location VARCHAR(70) NOT NULL,
Capacity_perday INT NOT NULL,
Capacity_perMonth INT NOT NULL,
Status VARCHAR(20) NOT NULL,   
);

--- BRANCHES
CREATE TABLE SERA.Branches (
 Branch_id INT IDENTITY(1,1) PRIMARY KEY,
 Branch_name VARCHAR(60) NOT NULL,
 Location VARCHAR(70) NOT NULL,
 Manager VARCHAR(60) NULL,
 Phone VARCHAR(14) NULL,
 Branch_Type VARCHAR(30) NULL,
 Active_Flag BIT NOT NULL DEFAULT 1
);

---- PAYMENTH METHODS 
CREATE TABLE SERA.Payment_Methods (
    PaymentMethod_id INT IDENTITY(1,1) PRIMARY KEY,
    PaymentMethod_Name VARCHAR(30) NOT NULL
);
-- Sales Date
CREATE TABLE SERA.Sales_Date (
Date_id INT IDENTITY(1000 , 1) PRIMARY KEY,
Full_Date DATE,
Year INT,
Month INT,
Quarter INT
);

--- Orders 
CREATE TABLE SERA.Orders (
Order_id INT IDENTITY(1000 , 1) PRIMARY KEY,                    
Date_id INT NOT NULL,                    
PaymentMethod_id INT NOT NULL,                 
Order_Status VARCHAR(60) NOT NULL,                                                    
Shipping_Date DATE NULL,                            
FOREIGN KEY (Date_id) REFERENCES SERA.Sales_Date(Date_id),
FOREIGN KEY (PaymentMethod_id) REFERENCES SERA.Payment_Methods(PaymentMethod_id)
);



------------------------- 4) FACT TABLES -------------------------

-- Fact Sales
CREATE TABLE SERA.Fact_Sales (
Sale_id INT IDENTITY(1000 , 1) PRIMARY KEY,
Product_id INT,
Trader_id INT,
Customer_id INT,
Branch_id INT,
Order_id INT,
Date_id INT,
Quantity INT,
Unit_Price DECIMAL(10,2),
Discount_amount DECIMAL(10,2),
Total_Amount DECIMAL (10,2),
Return_Flag BIT DEFAULT 0,
IsCancelled BIT DEFAULT 0,
IsPromotion BIT DEFAULT 0,
FOREIGN KEY (Product_id ) REFERENCES SERA.Products(Product_id),
FOREIGN KEY (Trader_id ) REFERENCES SERA.Traders(Trader_id),
FOREIGN KEY (Customer_id ) REFERENCES SERA.Customers(Customer_id),
FOREIGN KEY (Branch_id ) REFERENCES SERA.Branches(Branch_id),
FOREIGN KEY (Order_id ) REFERENCES SERA.Orders(Order_id),
FOREIGN KEY (Date_id ) REFERENCES SERA.Sales_Date(Date_id)
);

-- Fact Production
CREATE TABLE SERA.Fact_Production (
ProductionFactID INT IDENTITY(1000,1) PRIMARY KEY,
Product_id INT,
Factory_id INT,
Date_id INT,
QuantityProduced INT,
Unit_Production_Cost DECIMAL(10,2),
Operating_Cost DECIMAL(10,2),
Labor_Cost DECIMAL(10,2),
Electricity_Cost DECIMAL(10,2),
Maintenance_Cost DECIMAL(10,2),
FOREIGN KEY (Product_id) REFERENCES SERA.Products(Product_id),
FOREIGN KEY (Factory_id) REFERENCES SERA.Factory(Factory_id),
FOREIGN KEY (Date_id) REFERENCES SERA.Sales_Date(Date_id)
);
 



ALTER DATABASE SERA SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
DROP DATABASE SERA;


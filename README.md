# 📊 SERA Sales & Production Analytics Project

## 🔹 Project Overview

This project represents an end-to-end **Sales and Production Analytics** solution built using SQL Server.
It simulates a realistic business environment for a carpet manufacturing and distribution company, covering sales, customers, traders, branches, factories, and production operations.

The main objective is to design a structured **data warehouse-style model**, generate realistic synthetic data, and derive meaningful **business KPIs** that support decision-making.

---

## 🔹 Data Disclaimer

> **Important Notice**
> All data used in this project is **synthetic (demo data)**.
> It was manually generated using SQL logic and probability-based rules for **educational and portfolio purposes only**.
> The data does **not** represent real customers, transactions, factories, or companies.

---

## 🔹 Business Scenario

SERA is a mid-sized company operating in carpet manufacturing and sales.
The business operates through multiple factories, branches, traders, and customer segments.

The project aims to answer key business questions such as:

* How is revenue performing across time, products, and customer segments?
* Which products and categories drive the highest sales?
* What is the impact of discounts, returns, and cancellations?
* How efficient are factories in terms of production and costs?

---

## 🔹 Data Model

The database follows a **Star Schema–inspired design**, separating transactional facts from descriptive dimensions.

### Dimension Tables

* **Categories** – Product classification
* **Products** – Product details (size, color, price)
* **Customers** – Customer profiles and segments
* **Traders** – Sales traders and partners
* **Branches** – Sales branches and locations
* **Factory** – Manufacturing facilities
* **Payment_Methods** – Payment types
* **Sales_Date** – Time dimension for analysis

### Fact Tables

* **Fact_Sales** – Sales transactions, quantities, revenue, discounts, returns, promotions, and cancellations
* **Fact_Production** – Production quantities and cost breakdowns

---

## 🔹 Time Dimension

A dedicated **Time Dimension (`Sales_Date`)** is used to support:

* Daily, monthly, quarterly, and yearly analysis
* Trend and seasonality reporting
* Consistent time-based KPIs

All fact tables are linked using `Date_id`.

---

## 🔹 Synthetic Data Generation Logic

The dataset was generated using controlled and realistic logic, including:

* Randomized product, customer, branch, and trader selection
* Probability-based flags for:

  * Returns (~5%)
  * Cancellations (~3%)
  * Promotions (~20%)
* Discount rates applied within defined ranges
* Shipping dates generated with valid delays after order dates
* Production costs calculated using unit cost formulas
* Customer segmentation (VIP, Class A, Class B, Class C)

This approach ensures the data behaves similarly to real-world business data.

---

## 🔹 Key KPIs

### Revenue & Sales KPIs

* Total Revenue
* Revenue by Product and Category
* Top Selling Products (Quantity & Revenue)
* Revenue by Customer Segment
* Revenue Lost Due to Returns
* Total Discounts
* Monthly & Yearly Revenue Trends

### Customer KPIs

* Top Customers by Sales
* Number of Orders per Customer

### Branch & Trader KPIs

* Revenue per Branch
* Revenue per Trader
* Trader Performance by Product

### Product & Category KPIs

* Average Unit Price per Product
* Max & Min Product Prices
* Product Cancellations Analysis

### Factory & Production KPIs

* Production Quantity by Factory
* Production Quantity by Product
* Total Production Cost
* Average Unit Production Cost
* Monthly Production Trends

---

## 🔹 Tools & Technologies

* **SQL Server** – Data modeling, data generation, and analytics queries
* **T-SQL** – Business logic and KPI calculations
* **Power BI (Optional)** – Visualization and dashboarding
* **GitHub** – Version control and documentation

---

## 🔹 How to Run the Project

1. Create the database and schema.
2. Execute table creation scripts.
3. Run synthetic data insertion scripts.
4. Execute KPI queries or connect the database to Power BI for visualization.

---

## 🔹 Key Takeaways

This project demonstrates:

* Strong data modeling fundamentals
* Advanced SQL scripting for data generation
* KPI-driven analytical thinking
* Ability to simulate realistic business scenarios using synthetic data

---

📌 *This repository is intended for learning, practice, and portfolio presentation purposes.*

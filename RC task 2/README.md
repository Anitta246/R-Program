# High-Performance In-Memory Data Wrangling using data.table

## Week 2 Project

### Student Name : Maria Anitta G
### Register Number :2446032

---

# Project Overview

This project demonstrates high-performance in-memory data wrangling using the **data.table** package in R. A synthetic sales dataset containing **500,000 records** is generated and processed efficiently through data cleaning, manipulation, aggregation, business analysis, and visualization.

---

# Objectives

- Generate a large sales dataset.
- Import data using data.table.
- Explore and clean the dataset.
- Perform fast data manipulation.
- Create new business metrics.
- Group and summarize data.
- Generate business reports.
- Visualize business insights.

---

# Software Requirements

- R (Version 4.0 or above)
- RStudio
- data.table package

---

# Project Structure

```
Week2_Project/
│
├── sales_transactions.csv
├── README.md
├── Week2_Project.R
│
└── Output/
      ├── customer_summary.csv
      ├── product_summary.csv
      ├── city_summary.csv
      ├── category_summary.csv
      ├── city_transactions.png
      ├── category_revenue.png
      ├── top_customers.png
      └── payment_distribution.png
```

---

# Dataset Information

The generated dataset contains **500,000 sales transactions** with the following attributes:

- TransactionID
- CustomerID
- CustomerName
- Gender
- Age
- ProductID
- ProductName
- Category
- Quantity
- UnitPrice
- Discount
- GST
- PaymentMethod
- City
- State
- OrderDate
- SalesPerson

---

# Project Workflow

## Step 1
Generate a synthetic sales dataset using the **data.table** package.

## Step 2
Export the generated dataset into a CSV file.

## Step 3
Import the dataset using **fread()**.

## Step 4
Explore the dataset.

- Summary statistics
- Missing values
- Duplicate records
- Unique customers
- Unique products
- Unique cities

## Step 5
Perform data cleaning.

- Remove duplicate records
- Rename columns
- Convert date datatype

## Step 6
Manipulate data.

- Select columns
- Filter records
- Sort records
- Find top products
- Find highest quantity transactions

## Step 7
Create new calculated columns.

- Revenue
- Discount Amount
- GST Amount
- Net Revenue

## Step 8
Create indexes using keys.

- CustomerID
- ProductID

## Step 9
Perform grouping and aggregation.

- Customer Summary
- Product Summary
- City Summary
- Category Summary

## Step 10
Generate business reports.

Reports are exported into the **Output** folder.

## Step 11
Perform business analysis.

- Highest revenue city
- Highest revenue product
- Top customer
- Payment method distribution
- Average net revenue
- Highest revenue category

## Step 12
Generate visualizations.

- Transactions by City
- Revenue by Category
- Top 20 Customers
- Payment Distribution

---

# Output Files

## CSV Reports

- customer_summary.csv
- product_summary.csv
- city_summary.csv
- category_summary.csv

## Graphs

- city_transactions.png
- <img width="480" height="480" alt="city_transactions" src="https://github.com/user-attachments/assets/41312111-7b06-418d-8065-9e2a3c34f80a" />

- category_revenue.png
- <img width="480" height="480" alt="category_revenue" src="https://github.com/user-attachments/assets/ee0a1a97-37e8-4313-ba81-64f9dda4981d" />

- top_customers.png
- <img width="480" height="480" alt="top_customers" src="https://github.com/user-attachments/assets/40ed8f2a-93f6-4201-b78c-1251f2ff0732" />

- payment_distribution.png
- <img width="480" height="480" alt="payment_distribution" src="https://github.com/user-attachments/assets/cea0191f-ba82-4413-b643-e64f5b4cce06" />


---

# Key Features

- High-performance data processing
- Efficient in-memory computation
- Fast data import and export
- Data cleaning
- Business analytics
- Report generation
- Visualization using base R graphics

---

# Conclusion

This project successfully demonstrates the power of the **data.table** package for handling large datasets efficiently in R. It covers the complete workflow from data generation to business reporting and visualization, making it suitable for real-world analytics applications.

---

## Author

**Student Name :*Maria Anitta G*

**Register Number :*2446032*

**Course :** High-Performance In-Memory Data Wrangling (Week 2 Project)

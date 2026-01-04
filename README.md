# SuperStore-Sales-Analysis Python + SQL + Tableau

🔍 This README summarizes the project objectives and outcomes.  
For an in-depth understanding of the methodology, data processing steps,  
and analytical queries, please consult the accompanying Jupyter Notebook  
and SQL scripts in the repository.

## Project Overview

**Project Title**: SuperStore Sales Analysis

This project is a complete end-to-end data analysis workflow
from raw data to business insights using Python, SQL, and Tableau.
The goal is to analyze sales performance, profitability, discount impact, and customer behavior, then transform insights into a business-ready dashboard.

This project demonstrates my ability to:

Clean and prepare real-world data

Analyze data using Python

Translate analysis into SQL queries

Build an interactive Tableau dashboard for storytelling

## Business Questions Answered

What drives profit and loss across categories and regions?

How do discount levels affect profitability?

Which segments, products, and regions perform best?

Are high sales always linked to high profit?

Where should the business reduce discounts or focus marketing?


## Tools & Technologies

Python: Pandas, NumPy, Matplotlib, Seaborn

SQL: MySQL (data modeling & analytical queries)

Tableau: Interactive dashboards & KPIs

Jupyter Notebook

## Data Preparation (Python)

1. **Removed duplicates & invalid records

```
#importing relevant Librarys
import pandas as pd 
import numpy as np 
import matplotlib.pyplot as plt 
import seaborn as sns 
sns.set()
```
```
#draging the data file
data = pd.read_csv('/Users/kacem/Downloads/SuperStoreOrders.csv')
#Exploring the data 
data.head()

#Show the mac columns and rows

pd.options.display.max_columns = None
pd.options.display.max_rows = None

data.head()

```

<img width="1199" height="796" alt="Screenshot 2026-01-04 at 13 01 02" src="https://github.com/user-attachments/assets/f3b235a4-7112-4c0a-911d-37b28147be14" />

```
data[data.duplicated()]

df.info()

```
Fixed date formats
```

df['order_date'] = df['order_date'].astype('datetime64[ns]')
df['ship_date'] = df['ship_date'].astype('datetime64[ns]')
df['sales'] = pd.to_numeric(df['sales'], errors='coerce')
df.dtypes

```
Handled missing values

Created derived features:

Profit_Margin

Order_Year

Order_Month

Validated discount and profit distributions

# Why Python?
Python allows fast iteration, flexible transformations, and visual exploration before moving to SQL.

## Exploratory Data Analysis (Python)

### Analysis performed:

Sales & profit trends over time

Category & sub-category performance

Regional profitability comparison

Discount distribution analysis

Profit vs discount relationship

### 📊 Visualizations:

Bar charts

Line charts

Scatter plots

Distribution plots

## Database Analysis (SQL)

After cleaning, the dataset was imported into MySQL to simulate a real business environment.

### Key SQL analyses:
### 1. Database Setup

- **Table Creation**: The project starts by creating A table named `superstore` is created to store the superstore data. The table structure includes columns for transaction 

```sql

DROP DATABASE IF EXISTS superstore;

CREATE DATABASE IF NOT EXISTS superstore;


USE superstore;

DROP TABLE IF EXISTS superstore;

CREATE TABLE superstore (
    order_id VARCHAR(30),
    order_date DATE,
    ship_date DATE,
    ship_mode VARCHAR(50),
    customer_name VARCHAR(100),
    segment VARCHAR(50),
    state VARCHAR(100),
    country VARCHAR(100),
    market VARCHAR(50),
    region VARCHAR(50),
    product_id VARCHAR(50),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    product_name TEXT,
    sales FLOAT,
    quantity INT,
    discount FLOAT,
    profit FLOAT,
    shipping_cost FLOAT,
    order_priority VARCHAR(20),
    year INT,
    profit_margin FLOAT,
    order_year INT,
    order_month INT
);


LOAD DATA LOCAL INFILE '/Users/kacem/superstore_clean.csv'
INTO TABLE superstore
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
```

Total sales & profit by region

<img width="770" height="713" alt="Screenshot 2025-12-31 at 16 38 15" src="https://github.com/user-attachments/assets/3db984ab-1497-47fd-a104-6b1f7403f9fe" />

Profitability by category & segment
<img width="781" height="683" alt="Screenshot 2025-12-31 at 16 39 48" src="https://github.com/user-attachments/assets/f9ac1527-5f25-4cd6-91db-6391ff4187fd" />

Discount impact on profit


Top & bottom performing products

Year-over-year growth analysis

### 📌 Why SQL?
SQL demonstrates the ability to work with production-like databases and perform efficient aggregations at scale.

## Dashboard Development (Tableau)

An interactive Tableau dashboard was created to tell the business story visually.

### 📊 Dashboard Components

#### KPI Cards

Total Sales

Total Profit

Profit Margin

Total Orders

#### Core Visuals

Sales & Profit by Region (Map / Bar)

Category & Sub-Category Performance

Discount vs Profit Analysis

Segment Performance Comparison

Monthly Sales Trend

#### Filters


Region

Category

Segment

### 📌 Why Tableau?
Tableau allows non-technical stakeholders to explore insights dynamically and supports executive-level storytelling.

The dashboard was designed with a business-user mindset,
focusing on clarity, interactivity, and decision support.

## 🧠 Key Insights

1. **High discounts do not always increase profitability

2. **Certain regions generate high sales but low profit margins

3. **Technology category shows strong profit contribution

4. **Consumer segment drives the highest sales volume

5. **Strategic discounting is more effective than blanket discounts

## 📈 Final Deliverables

✔ Cleaned & structured dataset

✔ Python EDA notebook

✔ SQL analytical queries

✔ Interactive Tableau dashboard

✔ Business-driven insights

## 🚀 How This Project Adds Value

This project demonstrates:

End-to-end analytical thinking

Real business KPI analysis

Multi-tool workflow (Python → SQL → Tableau)

Data storytelling skills

Portfolio-ready professional presentation

📌 Next Improvements (Business Extensions)

Add forecasting model (sales prediction)

Customer lifetime value analysis

Advanced discount optimization model

Automated ETL pipeline

## 🧩 Skills Demonstrated

- Data Cleaning & Feature Engineering (Python)
- Exploratory Data Analysis (EDA)
- Business KPI Definition
- SQL Aggregation & Analytical Queries
- Data Visualization & Storytelling
- Dashboard Design (Tableau)
- Insight Communication for Stakeholders

## 🔗 Links

📊 Tableau Dashboard: 
<img width="1790" height="1018" alt="Screenshot 2026-01-04 at 12 44 17" src="https://github.com/user-attachments/assets/ad6d4f09-c61d-4be9-8a92-41d721ed6f4f" />


📁 Dataset: Superstore Sample Data

💻 Notebook & SQL Scripts: (this repository)

👤 Author

Kacem Ziouate
Aspiring Data Analyst | Python · SQL · Tableau
📍 Morocco





















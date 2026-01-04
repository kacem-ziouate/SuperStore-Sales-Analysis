# SuperStore-Sales-Analysis Python + SQL + Tableau

## Project Overview

**Project Title**: SuperStore Sales Analysis

This project is a complete end-to-end data analytics case study built using the Superstore dataset.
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
<img width="1199" height="796" alt="Screenshot 2026-01-04 at 13 01 02" src="https://github.com/user-attachments/assets/dd98f7b9-0d05-4598-baaf-1e5df3778a6d" />


```



<img width="1199" height="796" alt="Screenshot 2026-01-04 at 13 01 02" src="https://github.com/user-attachments/assets/f3b235a4-7112-4c0a-911d-37b28147be14" />

Fixed date formats

Created new features:

Profit_Margin

Order_Year

Order_Month

Validated discount ranges and outliers






















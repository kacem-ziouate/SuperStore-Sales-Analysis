SET GLOBAL local_infile = 1;
SHOW VARIABLES LIKE 'local_infile';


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



# DATA UNDERSTANDING
## Check table structure
DESCRIBE superstore;

## Number of rows
SELECT COUNT(*) AS total_rows
FROM superstore;

## Date range of data
SELECT 
    MIN(order_date) AS first_order,
    MAX(order_date) AS last_order
FROM superstore;

# BASIC BUSINESS METRICS 

## Total Sales, Profit, Quantity
SELECT
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_quantity
FROM superstore;

## Overall Profit Margin

SELECT
    ROUND(SUM(profit) / SUM(sales) * 100, 2) AS profit_margin_percent
FROM superstore;

# TIME ANALYSIS

## Sales & Profit by Year

SELECT
    year,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY year
ORDER BY year;

##Monthly Trend (Seasonality)

SELECT
    order_Month,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY order_Month
ORDER BY order_Month;
/* looking for :
Best months

Worst months

Seasonal spikes
*/

# CUSTOMER & SEGMENT ANALYSIS

## Sales & Profit by Segment

SELECT
    segment,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY segment
ORDER BY total_sales DESC;

## Top 10 Customers by Sales

SELECT
    customer_name,
    ROUND(SUM(sales), 2) AS total_sales
FROM superstore
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;

# GEOGRAPHICAL ANALYSIS

## Sales & Profit by Country

SELECT
    country,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY country
ORDER BY total_sales DESC;

## Region Performance

SELECT
    region,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY region
ORDER BY total_profit DESC;

# PRODUCT ANALYSIS

## Category Performance

SELECT
    category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY category;

## Sub-Category Profitability

SELECT
    sub_category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY sub_category
ORDER BY total_profit DESC;

## LOSS-MAKING Products

SELECT
    product_name,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY product_name
HAVING total_profit < 0
ORDER BY total_profit;

# DISCOUNT ANALYSIS

## DISCOUNT ANALYSIS

SELECT
    discount,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY discount
ORDER BY discount;

## Average Profit Margin by Discount

SELECT
    discount,
    ROUND(AVG(Profit_Margin), 2) AS avg_profit_margin
FROM superstore
GROUP BY discount
ORDER BY discount;

 ###Are discounts killing profitability?
 
# SHIPPING & OPERATIONS ANALYSIS
 
## Shipping Mode Performance
 
SELECT
    ship_mode,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(AVG(shipping_cost), 2) AS avg_shipping_cost
FROM superstore
GROUP BY ship_mode;

## Order Priority Analysis

SELECT
    order_priority,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY order_priority;

# ADVANCED SQ

## Year-over-Year Sales Growth

SELECT
    year,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(
        (SUM(sales) - LAG(SUM(sales)) OVER (ORDER BY year)) /
        LAG(SUM(sales)) OVER (ORDER BY year) * 100,
        2
    ) AS yoy_growth_percent
FROM superstore
GROUP BY year;

## Top Product per Category

SELECT *
FROM (
    SELECT
        category,
        product_name,
        SUM(sales) AS total_sales,
        RANK() OVER (PARTITION BY category ORDER BY SUM(sales) DESC) AS rnk
    FROM superstore
    GROUP BY category, product_name
) ranked
WHERE rnk = 1;

# PREP FOR TABLEAU

SELECT
  CASE
    WHEN discount = 0 THEN 'No Discount'
    WHEN discount <= 0.2 THEN 'Low Discount'
    WHEN discount <= 0.4 THEN 'Medium Discount'
    ELSE 'High Discount'
  END AS Discount_Group,
  SUM(sales) AS Total_Sales,
  SUM(profit) AS Total_Profit
FROM superstore
GROUP BY Discount_Group
ORDER BY Total_Sales DESC;









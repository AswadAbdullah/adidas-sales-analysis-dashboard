CREATE DATABASE adidas_sales;
use adidas_sales;
SELECT * FROM `adidas us sales`;

-- Retailer-wise Total Sales & Profit
SELECT retailer,
       SUM(total_sales) AS total_sales,
       SUM(operating_profit) AS total_profit
FROM `adidas us sales`
GROUP BY retailer
ORDER BY total_sales DESC;

-- Region-wise Performance
SELECT region, state,
       SUM(total_sales) AS total_sales,
       SUM(units_sold) AS total_units
FROM `adidas us sales`
GROUP BY region, state
ORDER BY total_sales DESC;

-- product_wise unit_sold & revenue
SELECT 
    product,
    SUM(units_sold) AS units_sold,
    SUM(total_sales) AS revenue,
    ROUND(SUM(operating_profit) * 100.0 / SUM(total_sales),
            2) AS profit_margin_pct
FROM
    `adidas us sales`
GROUP BY product
ORDER BY revenue DESC;

-- sales_method analysis
SELECT sales_method,
       SUM(total_sales) AS revenue,
       AVG(operating_profit) AS avg_profit
FROM `adidas us sales`
GROUP BY sales_method
ORDER BY revenue DESC;

-- monthly sales trend
SELECT DATE_FORMAT(invoice_date, '%Y-%m') AS month,
       SUM(total_sales) AS monthly_sales
FROM `adidas us sales`
GROUP BY month
ORDER BY month;

-- Top 5 cities
SELECT city,
       SUM(total_sales) AS total_sales
FROM `adidas us sales`
GROUP BY city
ORDER BY total_sales DESC
LIMIT 5;







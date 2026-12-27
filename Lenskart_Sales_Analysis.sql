CREATE DATABASE lenskart_sales_analysis;
USE lenskart_sales_analysis;
SELECT COUNT(*) AS total_rows
FROM lenskart_sales;
SELECT * FROM lenskart_sales
LIMIT 100;
DESCRIBE lenskart_sales;
SELECT
    MIN(discount_percent) AS minimum_discount,
    MAX(discount_percent) AS maximum_discount,
    COUNT(*) AS total_records
FROM lenskart_sales;
SELECT
    MIN(net_sales_amount) AS minimum_sales,
    MAX(net_sales_amount) AS maximum_sales,
    COUNT(*) AS total_records
FROM lenskart_sales;
SELECT
    MIN(customer_age) AS minimum_age,
    MAX(customer_age) AS maximum_age,
    COUNT(*) AS total_records
FROM lenskart_sales;
SELECT
    MIN(order_date) AS first_order_date,
    MAX(order_date) AS last_order_date,
    COUNT(*) AS total_records
FROM lenskart_sales;
SELECT COUNT(*) AS missing_order_dates
FROM lenskart_sales
WHERE order_date IS NULL;
SELECT COUNT(*) AS invalid_order_dates
FROM lenskart_sales
WHERE order_date < '2022-01-01'
   OR order_date > '2025-12-31';
SELECT COUNT(*) AS total_rows, COUNT(DISTINCT order_id) AS unique_order_ids
FROM lenskart_sales;
SELECT
    SUM(order_id IS NULL OR TRIM(order_id) = '') AS missing_order_id,
    SUM(order_date IS NULL) AS missing_order_date,
    SUM(city IS NULL OR TRIM(city) = '') AS missing_city,
    SUM(state IS NULL OR TRIM(state) = '') AS missing_state,
    SUM(sales_channel IS NULL OR TRIM(sales_channel) = '') AS missing_sales_channel,
    SUM(store_type IS NULL OR TRIM(store_type) = '') AS missing_store_type,
    SUM(product_category IS NULL OR TRIM(product_category) = '') AS missing_product_category,
    SUM(quantity IS NULL) AS missing_quantity,
    SUM(unit_price IS NULL) AS missing_unit_price,
    SUM(discount_percent IS NULL) AS missing_discount_percent,
    SUM(net_sales_amount IS NULL) AS missing_net_sales,
    SUM(payment_mode IS NULL OR TRIM(payment_mode) = '') AS missing_payment_mode,
    SUM(customer_gender IS NULL OR TRIM(customer_gender) = '') AS missing_customer_gender,
    SUM(customer_age IS NULL) AS missing_customer_age
FROM lenskart_sales;
SELECT
    MIN(quantity) AS min_quantity,
    MAX(quantity) AS max_quantity,
    MIN(unit_price) AS min_unit_price,
    MAX(unit_price) AS max_unit_price,
    MIN(discount_percent) AS min_discount,
    MAX(discount_percent) AS max_discount,
    MIN(net_sales_amount) AS min_net_sales,
    MAX(net_sales_amount) AS max_net_sales,
    MIN(customer_age) AS min_customer_age,
    MAX(customer_age) AS max_customer_age
FROM lenskart_sales;
SELECT DISTINCT discount_percent
FROM lenskart_sales
ORDER BY discount_percent;
SELECT COUNT(*) AS higher_amount_records
FROM lenskart_sales
WHERE net_sales_amount -
      (quantity * unit_price *
      (1 - discount_percent / 100)) > 0.01;
SELECT COUNT(*) AS lower_amount_records
FROM lenskart_sales
WHERE net_sales_amount -
      (quantity * unit_price *
      (1 - discount_percent / 100)) < -0.01;
SELECT
    COUNT(*) AS total_orders,
    SUM(quantity) AS total_units_sold,
    SUM(net_sales_amount) AS total_net_sales,
    AVG(net_sales_amount) AS average_order_value,
    AVG(discount_percent) AS average_discount
FROM lenskart_sales;
SELECT
    YEAR(order_date) AS sales_year,
    MONTH(order_date) AS sales_month,
    SUM(net_sales_amount) AS monthly_net_sales,
    COUNT(*) AS total_orders
FROM lenskart_sales
GROUP BY
    YEAR(order_date),
    MONTH(order_date)
ORDER BY
    sales_year,
    sales_month;
SELECT
    YEAR(order_date) AS sales_year,
    MONTH(order_date) AS sales_month,
    SUM(net_sales_amount) AS monthly_net_sales,
    COUNT(*) AS total_orders
FROM lenskart_sales
GROUP BY
    YEAR(order_date),
    MONTH(order_date)
ORDER BY monthly_net_sales DESC
LIMIT 10;
SELECT
    YEAR(order_date) AS sales_year,
    MONTH(order_date) AS sales_month,
    SUM(net_sales_amount) AS monthly_net_sales,
    COUNT(*) AS total_orders
FROM lenskart_sales
GROUP BY
    YEAR(order_date),
    MONTH(order_date)
ORDER BY monthly_net_sales ASC
LIMIT 10;
SELECT
    product_category,
    COUNT(*) AS total_orders,
    SUM(quantity) AS total_units_sold,
    SUM(net_sales_amount) AS total_net_sales
FROM lenskart_sales
GROUP BY product_category
ORDER BY total_net_sales DESC;
SELECT
    state,
    COUNT(*) AS total_orders,
    SUM(quantity) AS total_units_sold,
    SUM(net_sales_amount) AS total_net_sales
FROM lenskart_sales
GROUP BY state
ORDER BY total_net_sales DESC;
SELECT
    city,
    state,
    COUNT(*) AS total_orders,
    SUM(quantity) AS total_units_sold,
    SUM(net_sales_amount) AS total_net_sales
FROM lenskart_sales
GROUP BY
    city,
    state
ORDER BY total_net_sales DESC
LIMIT 10;
SELECT
    sales_channel,
    COUNT(*) AS total_orders,
    SUM(quantity) AS total_units_sold,
    SUM(net_sales_amount) AS total_net_sales,
    AVG(net_sales_amount) AS average_order_value
FROM lenskart_sales
GROUP BY sales_channel
ORDER BY total_net_sales DESC;
SELECT
    store_type,
    COUNT(*) AS total_orders,
    SUM(quantity) AS total_units_sold,
    SUM(net_sales_amount) AS total_net_sales,
    AVG(net_sales_amount) AS average_order_value
FROM lenskart_sales
GROUP BY store_type
ORDER BY total_net_sales DESC;
SELECT
    discount_percent,
    COUNT(*) AS total_orders,
    SUM(quantity) AS total_units_sold,
    SUM(net_sales_amount) AS total_net_sales,
    AVG(net_sales_amount) AS average_order_value
FROM lenskart_sales
GROUP BY discount_percent
ORDER BY discount_percent;
SELECT
    customer_gender,
    COUNT(*) AS total_orders,
    SUM(quantity) AS total_units_sold,
    SUM(net_sales_amount) AS total_net_sales,
    AVG(net_sales_amount) AS average_order_value
FROM lenskart_sales
GROUP BY customer_gender
ORDER BY total_net_sales DESC;
SELECT
    customer_age,
    COUNT(*) AS total_orders,
    SUM(quantity) AS total_units_sold,
    SUM(net_sales_amount) AS total_net_sales,
    AVG(net_sales_amount) AS average_order_value
FROM lenskart_sales
GROUP BY customer_age
ORDER BY customer_age;
SELECT
    '18-25' AS age_group,
    COUNT(*) AS total_orders,
    SUM(quantity) AS total_units_sold,
    SUM(net_sales_amount) AS total_net_sales,
    AVG(net_sales_amount) AS average_order_value
FROM lenskart_sales
WHERE customer_age BETWEEN 18 AND 25

UNION ALL

SELECT
    '26-35',
    COUNT(*),
    SUM(quantity),
    SUM(net_sales_amount),
    AVG(net_sales_amount)
FROM lenskart_sales
WHERE customer_age BETWEEN 26 AND 35

UNION ALL

SELECT
    '36-45',
    COUNT(*),
    SUM(quantity),
    SUM(net_sales_amount),
    AVG(net_sales_amount)
FROM lenskart_sales
WHERE customer_age BETWEEN 36 AND 45

UNION ALL

SELECT
    '46-55',
    COUNT(*),
    SUM(quantity),
    SUM(net_sales_amount),
    AVG(net_sales_amount)
FROM lenskart_sales
WHERE customer_age BETWEEN 46 AND 55

UNION ALL

SELECT
    '56-64',
    COUNT(*),
    SUM(quantity),
    SUM(net_sales_amount),
    AVG(net_sales_amount)
FROM lenskart_sales
WHERE customer_age BETWEEN 56 AND 64;
SELECT
    payment_mode,
    COUNT(*) AS total_orders,
    SUM(quantity) AS total_units_sold,
    SUM(net_sales_amount) AS total_net_sales,
    AVG(net_sales_amount) AS average_order_value
FROM lenskart_sales
GROUP BY payment_mode
ORDER BY total_net_sales DESC;
SELECT
    COUNT(*) AS total_orders,
    SUM(quantity) AS total_units_sold,
    SUM(net_sales_amount) AS total_net_sales,
    AVG(net_sales_amount) AS average_order_value
FROM lenskart_sales;
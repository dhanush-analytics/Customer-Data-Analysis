USE project_customer_segmentation;
SHOW TABLES;
DESCRIBE customer;
SELECT COUNT(*) AS total_records
FROM customer;
SELECT * FROM customer
LIMIT 10;
SELECT
    SUM(CASE WHEN invoice_no IS NULL THEN 1 ELSE 0 END) AS invoice_nulls,
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS customer_nulls,
    SUM(CASE WHEN gender IS NULL THEN 1 ELSE 0 END) AS gender_nulls,
    SUM(CASE WHEN age IS NULL THEN 1 ELSE 0 END) AS age_nulls,
    SUM(CASE WHEN category IS NULL THEN 1 ELSE 0 END) AS category_nulls,
    SUM(CASE WHEN quantity IS NULL THEN 1 ELSE 0 END) AS quantity_nulls,
    SUM(CASE WHEN price IS NULL THEN 1 ELSE 0 END) AS price_nulls,
    SUM(CASE WHEN payment_method IS NULL THEN 1 ELSE 0 END) AS payment_nulls,
    SUM(CASE WHEN invoice_date IS NULL THEN 1 ELSE 0 END) AS date_nulls,
    SUM(CASE WHEN shopping_mall IS NULL THEN 1 ELSE 0 END) AS mall_nulls
FROM customer;
SELECT
COUNT(*) AS total_records,
COUNT(DISTINCT invoice_no) AS unique_invoices
FROM customer;
SELECT gender,
COUNT(*) AS total_transcations
FROM customer
GROUP BY gender;
SELECT gender,
SUM(quantity * price) AS total_revenue
FROM customer
GROUP BY gender;
SELECT gender,
Avg(quantity * price) AS average_spending
FROM customer
GROUP BY gender;
SELECT
    category,
    COUNT(*) AS total_transactions,
    SUM(quantity) AS total_quantity,
    SUM(quantity * price) AS total_revenue
FROM customer
GROUP BY category
ORDER BY total_revenue DESC;
SELECT CASE
WHEN age BETWEEN 18 AND 25 THEN '18-25'
WHEN age BETWEEN 26 AND 35 THEN '26-35'
WHEN age BETWEEN 36 AND 45 THEN '36-45'
WHEN age BETWEEN 46 AND 55 THEN '46-55'
ELSE '56+'
END AS age_group,
COUNT(*) AS total_transactions,
SUM(quantity) AS total_quantity,
SUM(quantity * price) AS total_revenue
FROM customer
GROUP BY age_group
ORDER BY total_revenue DESC;
SELECT payment_method,
COUNT(*) AS total_transactions,
SUM(quantity * price) AS total_revenue
FROM customer
GROUP BY Payment_method
ORDER BY total_transactionS DESC;
SELECT gender,
payment_method,
COUNT(*) AS total_transactions,
SUM(quantity * price) AS total_revenue
FROM customer
GROUP BY gender, payment_method
ORDER BY gender, total_transactions DESC;
SELECT
    CASE
        WHEN age BETWEEN 18 AND 25 THEN '18-25'
        WHEN age BETWEEN 26 AND 35 THEN '26-35'
        WHEN age BETWEEN 36 AND 45 THEN '36-45'
        WHEN age BETWEEN 46 AND 55 THEN '46-55'
        ELSE '56+'
    END AS age_group,
    payment_method,
    COUNT(*) AS total_transactions,
    SUM(quantity * price) AS total_revenue
FROM customer
GROUP BY age_group, payment_method
ORDER BY age_group, total_transactions DESC;
SELECT shopping_mall,
COUNT(*) AS total_transactions,
SUM(quantity) AS total_quantity,
SUM(quantity * price) AS total_revenue
FROM customer
GROUP BY shopping_mall
ORDER BY total_revenue DESC;
SELECT 
YEAR(invoice_date) AS sales_year,
MONTH(invoice_date) AS sales_month,
COUNT(*) AS total_transactions,
SUM(quantity * price) AS total_revenue
FROM customer
GROUP BY 
YEAR(invoice_date),
MONTH(invoice_date)
ORDER BY 
sales_year,
sales_month;

SELECT
    YEAR(STR_TO_DATE(invoice_date, '%d-%m-%Y')) AS sales_year,
    MONTH(STR_TO_DATE(invoice_date, '%d-%m-%Y')) AS sales_month,
    COUNT(*) AS total_transactions,
    SUM(quantity * price) AS total_revenue
FROM customer
GROUP BY
    sales_year,
    sales_month
ORDER BY
    sales_year,
    sales_month;
SELECT
    YEAR(
        STR_TO_DATE(invoice_date, '%d-%m-%Y')
    ) AS sales_year,
    COUNT(*) AS total_transactions,
    SUM(quantity) AS total_quantity,
    SUM(quantity * price) AS total_revenue
FROM customer
GROUP BY sales_year
ORDER BY sales_year;
SELECT
    category,
    SUM(quantity) AS total_quantity,
    SUM(quantity * price) AS total_revenue
FROM customer
GROUP BY category
ORDER BY total_revenue DESC
LIMIT 5;
SELECT
    category,
    SUM(quantity) AS total_quantity
FROM customer
GROUP BY category
ORDER BY total_quantity DESC;
SELECT
    customer_id,
    COUNT(invoice_no) AS total_transactions,
    SUM(quantity * price) AS total_spending
FROM customer
GROUP BY customer_id
ORDER BY total_spending DESC
LIMIT 10;
SELECT
    customer_id,
    COUNT(invoice_no) AS total_transactions,
    SUM(quantity * price) AS total_spending
FROM customer
GROUP BY customer_id
ORDER BY total_transactions DESC
LIMIT 10;
SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN transaction_count = 1 THEN 1 ELSE 0 END) AS one_time_customers,
    SUM(CASE WHEN transaction_count > 1 THEN 1 ELSE 0 END) AS repeat_customers
FROM (
    SELECT
        customer_id,
        COUNT(invoice_no) AS transaction_count
    FROM customer
    GROUP BY customer_id
) AS customer_summary;
SELECT
    gender,
    CASE
        WHEN age BETWEEN 18 AND 25 THEN '18-25'
        WHEN age BETWEEN 26 AND 35 THEN '26-35'
        WHEN age BETWEEN 36 AND 45 THEN '36-45'
        WHEN age BETWEEN 46 AND 55 THEN '46-55'
        ELSE '56+'
    END AS age_group,
    COUNT(*) AS total_transactions,
    SUM(quantity * price) AS total_revenue
FROM customer
GROUP BY gender, age_group
ORDER BY gender, total_revenue DESC;
SELECT
    shopping_mall,
    gender,
    COUNT(*) AS total_transactions,
    SUM(quantity * price) AS total_revenue
FROM customer
GROUP BY shopping_mall, gender
ORDER BY shopping_mall, total_revenue DESC;
SELECT
    shopping_mall,
    category,
    SUM(quantity) AS total_quantity,
    SUM(quantity * price) AS total_revenue
FROM customer
GROUP BY shopping_mall, category
ORDER BY shopping_mall, total_quantity DESC;
SELECT
    YEAR(STR_TO_DATE(invoice_date, '%d-%m-%Y')) AS sales_year,
    MONTH(STR_TO_DATE(invoice_date, '%d-%m-%Y')) AS sales_month,
    MONTHNAME(STR_TO_DATE(invoice_date, '%d-%m-%Y')) AS month_name,
    SUM(quantity * price) AS total_revenue
FROM customer
GROUP BY
    YEAR(STR_TO_DATE(invoice_date, '%d-%m-%Y')),
    MONTH(STR_TO_DATE(invoice_date, '%d-%m-%Y')),
    MONTHNAME(STR_TO_DATE(invoice_date, '%d-%m-%Y'))
ORDER BY total_revenue DESC
LIMIT 1;
SELECT
    category,
    COUNT(*) AS total_transactions,
    SUM(quantity * price) AS total_revenue,
    ROUND(AVG(quantity * price), 2) AS average_transaction_value
FROM customer
GROUP BY category
ORDER BY average_transaction_value DESC;
SELECT
    COUNT(*) AS total_transactions,
    COUNT(DISTINCT customer_id) AS unique_customers,
    SUM(quantity) AS total_quantity_sold,
    SUM(quantity * price) AS total_revenue,
    ROUND(AVG(quantity * price), 2) AS average_transaction_value,
    COUNT(DISTINCT shopping_mall) AS total_shopping_malls,
    COUNT(DISTINCT category) AS total_categories
FROM customer;
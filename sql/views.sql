
CREATE VIEW view_monthly_revenue AS
SELECT
    DATE_FORMAT(created_at, '%Y-%m') AS revenue_month,
    SUM(buyer_transaction_fee + seller_transaction_fee) AS total_revenue
FROM orders
GROUP BY
    revenue_month
ORDER BY
    revenue_month;

CREATE VIEW view_sales_by_category AS
SELECT
    COUNT(o.order_id) AS total_orders,
    p.product_type
FROM
    orders o
JOIN
    products p ON o.product_id = p.product_id
GROUP BY
    p.product_type;

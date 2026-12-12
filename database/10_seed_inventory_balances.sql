
USE mydb;

INSERT INTO inventory_balances
    (product_id, quantity_on_hand, updated_at)
SELECT
    p.product_id,
    COALESCE(purchase_totals.total_received, 0)
        - COALESCE(sales_totals.total_sold, 0),
    NOW()
FROM products p

LEFT JOIN (
    SELECT
        product_id,
        SUM(quantity_received) AS total_received
    FROM purchase_order_items
    GROUP BY product_id
) AS purchase_totals
    ON p.product_id = purchase_totals.product_id

LEFT JOIN (
    SELECT
        product_id,
        SUM(quantity) AS total_sold
    FROM sales_order_items
    JOIN sales_orders
        ON sales_order_items.sales_order_id = sales_orders.sales_order_id
    WHERE sales_orders.status = 'completed'
    GROUP BY product_id
) AS sales_totals
    ON p.product_id = sales_totals.product_id;

SELECT
    p.sku,
    p.product_name,
    ib.quantity_on_hand,
    p.reorder_level
FROM inventory_balances ib
JOIN products p
    ON ib.product_id = p.product_id
ORDER BY p.product_id;

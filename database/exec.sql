USE mydb;

SELECT COUNT(*) AS total_products FROM products;
SELECT COUNT(*) AS total_users FROM users;
SELECT COUNT(*) AS total_purchase_orders FROM purchase_orders;
SELECT COUNT(*) AS total_sales_orders FROM sales_orders;
SELECT COUNT(*) AS total_inventory_movements FROM inventory_movements;

SELECT
    p.product_name,
    ib.quantity_on_hand,
    p.reorder_level
FROM products p
JOIN inventory_balances ib
    ON p.product_id = ib.product_id;
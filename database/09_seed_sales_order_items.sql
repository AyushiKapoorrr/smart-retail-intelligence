
USE mydb;

INSERT INTO sales_order_items
    (sales_order_id, product_id, quantity, unit_price)
VALUES
(
    (SELECT sales_order_id FROM sales_orders WHERE order_number = 'SO-2026-001'),
    (SELECT product_id FROM products WHERE sku = 'ELEC001'),
    3.000, 799.00
),
(
    (SELECT sales_order_id FROM sales_orders WHERE order_number = 'SO-2026-001'),
    (SELECT product_id FROM products WHERE sku = 'ELEC002'),
    2.000, 1299.00
),
(
    (SELECT sales_order_id FROM sales_orders WHERE order_number = 'SO-2026-002'),
    (SELECT product_id FROM products WHERE sku = 'CLTH001'),
    5.000, 599.00
),
(
    (SELECT sales_order_id FROM sales_orders WHERE order_number = 'SO-2026-002'),
    (SELECT product_id FROM products WHERE sku = 'HOME001'),
    4.000, 399.00
),
(
    (SELECT sales_order_id FROM sales_orders WHERE order_number = 'SO-2026-003'),
    (SELECT product_id FROM products WHERE sku = 'BEAU001'),
    3.000, 249.00
),
(
    (SELECT sales_order_id FROM sales_orders WHERE order_number = 'SO-2026-003'),
    (SELECT product_id FROM products WHERE sku = 'GROC001'),
    6.000, 499.00
);

SELECT * FROM sales_order_items;

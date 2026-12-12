
USE mydb;

INSERT INTO purchase_order_items
    (purchase_order_id, product_id, quantity_ordered,
     quantity_received, unit_cost)
VALUES
(
    (SELECT purchase_order_id FROM purchase_orders WHERE po_number = 'PO-2026-001'),
    (SELECT product_id FROM products WHERE sku = 'ELEC001'),
    20.000, 20.000, 450.00
),
(
    (SELECT purchase_order_id FROM purchase_orders WHERE po_number = 'PO-2026-001'),
    (SELECT product_id FROM products WHERE sku = 'ELEC002'),
    15.000, 15.000, 800.00
),
(
    (SELECT purchase_order_id FROM purchase_orders WHERE po_number = 'PO-2026-002'),
    (SELECT product_id FROM products WHERE sku = 'CLTH001'),
    30.000, 30.000, 300.00
),
(
    (SELECT purchase_order_id FROM purchase_orders WHERE po_number = 'PO-2026-002'),
    (SELECT product_id FROM products WHERE sku = 'HOME001'),
    20.000, 20.000, 200.00
),
(
    (SELECT purchase_order_id FROM purchase_orders WHERE po_number = 'PO-2026-003'),
    (SELECT product_id FROM products WHERE sku = 'BEAU001'),
    25.000, 25.000, 120.00
),
(
    (SELECT purchase_order_id FROM purchase_orders WHERE po_number = 'PO-2026-003'),
    (SELECT product_id FROM products WHERE sku = 'GROC001'),
    40.000, 40.000, 350.00
);

SELECT * FROM purchase_order_items;

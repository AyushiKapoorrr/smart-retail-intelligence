
USE mydb;

-- Record stock increases from received purchase orders
INSERT INTO inventory_movements
    (product_id, movement_type, quantity_change,
     quantity_before, quantity_after,
     purchase_order_item_id, sales_order_item_id,
     reason, performed_by_user_id, created_at)
SELECT
    poi.product_id,
    'purchase_receipt',
    poi.quantity_received,
    0.000,
    poi.quantity_received,
    poi.purchase_order_item_id,
    NULL,
    'Stock received from supplier',
    (SELECT user_id FROM users WHERE email = 'admin@smartretail.local'),
    NOW()
FROM purchase_order_items poi
JOIN purchase_orders po
    ON poi.purchase_order_id = po.purchase_order_id
WHERE po.status IN ('received', 'partially_received')
  AND poi.quantity_received > 0;


-- Record stock decreases from completed sales
INSERT INTO inventory_movements
    (product_id, movement_type, quantity_change,
     quantity_before, quantity_after,
     purchase_order_item_id, sales_order_item_id,
     reason, performed_by_user_id, created_at)
SELECT
    soi.product_id,
    'sale',
    -soi.quantity,
    poi.quantity_received,
    poi.quantity_received - soi.quantity,
    NULL,
    soi.sales_order_item_id,
    'Stock sold to customer',
    so.created_by_user_id,
    NOW()
FROM sales_order_items soi
JOIN sales_orders so
    ON soi.sales_order_id = so.sales_order_id
JOIN purchase_order_items poi
    ON poi.product_id = soi.product_id
WHERE so.status = 'completed';


SELECT * FROM inventory_movements;

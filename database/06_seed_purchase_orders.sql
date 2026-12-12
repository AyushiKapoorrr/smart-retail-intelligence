
USE mydb;

INSERT INTO purchase_orders
    (po_number, supplier_id, order_date, expected_delivery_date,
     status, notes, created_by_user_id, created_at, updated_at)
VALUES
(
    'PO-2026-001',
    COALESCE(
        (SELECT supplier_id FROM suppliers WHERE supplier_name = 'TechWorld Distributors'),
        (SELECT supplier_id FROM suppliers WHERE supplier_name = 'TechSource Distributors')
    ),
    '2026-12-01', '2026-12-05',
    'received', 'Electronics stock purchase',
    (SELECT user_id FROM users WHERE email = 'admin@smartretail.local'),
    NOW(), NOW()
),
(
    'PO-2026-002',
    (SELECT supplier_id FROM suppliers WHERE supplier_name = 'Fashion Hub Wholesale'),
    '2026-12-02', '2026-12-06',
    'received', 'Clothing and home products purchase',
    (SELECT user_id FROM users WHERE email = 'admin@smartretail.local'),
    NOW(), NOW()
),
(
    'PO-2026-003',
    COALESCE(
        (SELECT supplier_id FROM suppliers WHERE supplier_name = 'BeautyCare Suppliers'),
        (SELECT supplier_id FROM suppliers WHERE supplier_name = 'BeautyCare Traders')
    ),
    '2026-12-03', '2026-12-07',
    'received', 'Personal care and grocery stock purchase',
    (SELECT user_id FROM users WHERE email = 'admin@smartretail.local'),
    NOW(), NOW()
);

SELECT * FROM purchase_orders;

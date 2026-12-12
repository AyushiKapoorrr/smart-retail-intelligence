
USE mydb;

INSERT INTO sales_orders
    (order_number, sale_datetime, status, subtotal,
     discount_amount, tax_amount, total_amount, notes,
     created_by_user_id, created_at, updated_at)
VALUES
(
    'SO-2026-001', '2026-12-08 11:30:00', 'completed',
    4995.00, 0.00, 0.00, 4995.00,
    'Electronics customer sale',
    (SELECT user_id FROM users WHERE email = 'admin@smartretail.local'),
    NOW(), NOW()
),
(
    'SO-2026-002', '2026-12-09 14:15:00', 'completed',
    4591.00, 0.00, 0.00, 4591.00,
    'Clothing and home products sale',
    (SELECT user_id FROM users WHERE email = 'staff@smartretail.local'),
    NOW(), NOW()
),
(
    'SO-2026-003', '2026-12-10 16:00:00', 'completed',
    3741.00, 0.00, 0.00, 3741.00,
    'Personal care and grocery sale',
    (SELECT user_id FROM users WHERE email = 'staff@smartretail.local'),
    NOW(), NOW()
);

SELECT * FROM sales_orders;

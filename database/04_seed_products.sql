
USE mydb;

INSERT INTO products
    (sku, product_name, description, category_id, unit_of_measure,
     selling_price, reorder_level, is_active, created_at, updated_at)
VALUES
(
    'ELEC001', 'Wireless Mouse', '2.4 GHz wireless optical mouse',
    (SELECT category_id FROM categories WHERE category_name = 'Electronics'),
    'piece', 799.00, 10.000, 1, NOW(), NOW()
),
(
    'ELEC002', 'Mechanical Keyboard', 'USB mechanical keyboard',
    (SELECT category_id FROM categories WHERE category_name = 'Electronics'),
    'piece', 1299.00, 8.000, 1, NOW(), NOW()
),
(
    'CLTH001', 'Cotton T-Shirt', 'Regular fit cotton T-shirt',
    (SELECT category_id FROM categories WHERE category_name = 'Clothing'),
    'piece', 599.00, 10.000, 1, NOW(), NOW()
),
(
    'CLTH002', 'Denim Jeans', 'Regular fit denim jeans',
    (SELECT category_id FROM categories WHERE category_name = 'Clothing'),
    'piece', 1499.00, 8.000, 1, NOW(), NOW()
),
(
    'HOME001', 'Storage Container', 'Reusable kitchen storage container',
    (SELECT category_id FROM categories WHERE category_name = 'Home & Kitchen'),
    'piece', 399.00, 10.000, 1, NOW(), NOW()
),
(
    'HOME002', 'Water Bottle', 'Reusable stainless steel water bottle',
    (SELECT category_id FROM categories WHERE category_name = 'Home & Kitchen'),
    'piece', 499.00, 10.000, 1, NOW(), NOW()
),
(
    'BEAU001', 'Face Wash', 'Daily cleansing face wash',
    (SELECT category_id FROM categories WHERE category_name = 'Beauty & Personal Care'),
    'piece', 249.00, 10.000, 1, NOW(), NOW()
),
(
    'BEAU002', 'Moisturizer', 'Daily skin moisturizer',
    (SELECT category_id FROM categories WHERE category_name = 'Beauty & Personal Care'),
    'piece', 349.00, 8.000, 1, NOW(), NOW()
),
(
    'GROC001', 'Rice 5kg', 'Packaged rice 5 kg',
    (SELECT category_id FROM categories WHERE category_name = 'Grocery'),
    'pack', 499.00, 10.000, 1, NOW(), NOW()
),
(
    'GROC002', 'Wheat Flour 5kg', 'Packaged wheat flour 5 kg',
    (SELECT category_id FROM categories WHERE category_name = 'Grocery'),
    'pack', 299.00, 10.000, 1, NOW(), NOW()
);

SELECT * FROM products;

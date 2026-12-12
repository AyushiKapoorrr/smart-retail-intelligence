
USE mydb;

-- Insert retail product categories
INSERT INTO categories
    (category_name, description, is_active, created_at)
VALUES
    ('Electronics', 'Electronic devices and accessories', TRUE, NOW()),
    ('Clothing', 'Apparel and fashion products', TRUE, NOW()),
    ('Home & Kitchen', 'Household and kitchen essentials', TRUE, NOW()),
    ('Beauty & Personal Care', 'Beauty and personal care products', TRUE, NOW()),
    ('Grocery', 'Daily grocery and food essentials', TRUE, NOW())
ON DUPLICATE KEY UPDATE
    description = VALUES(description);

-- Verify categories
SELECT * FROM categories;

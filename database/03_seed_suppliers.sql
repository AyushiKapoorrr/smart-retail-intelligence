
USE mydb;

-- Insert sample suppliers
INSERT INTO suppliers
    (supplier_name, contact_person, email, phone, address, is_active, created_at, updated_at)
VALUES
    (
        'TechWorld Distributors',
        'Rahul Sharma',
        'rahul@techworld.example',
        '9876543210',
        'New Delhi, India',
        1,
        NOW(),
        NOW()
    ),
    (
        'Fashion Hub Wholesale',
        'Neha Verma',
        'neha@fashionhub.example',
        '9876543211',
        'Gurugram, India',
        1,
        NOW(),
        NOW()
    ),
    (
        'Home Essentials Supply',
        'Amit Gupta',
        'amit@homeessentials.example',
        '9876543212',
        'Faridabad, India',
        1,
        NOW(),
        NOW()
    ),
    (
        'BeautyCare Suppliers',
        'Priya Singh',
        'priya@beautycare.example',
        '9876543213',
        'New Delhi, India',
        1,
        NOW(),
        NOW()
    ),
    (
        'FreshMart Wholesale',
        'Karan Mehta',
        'karan@freshmart.example',
        '9876543214',
        'Gurugram, India',
        1,
        NOW(),
        NOW()
    );
SELECT * FROM suppliers;
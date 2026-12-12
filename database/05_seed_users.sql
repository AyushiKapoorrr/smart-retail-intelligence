
USE mydb;

INSERT INTO users
    (full_name, email, password_hash, role_id, is_active,
     last_login_at, created_at, updated_at)
VALUES
(
    'System Admin',
    'admin@smartretail.local',
    'TEMP_HASH_REPLACE_BEFORE_LOGIN',
    (SELECT role_id FROM roles WHERE role_name = 'Admin'),
    1, NULL, NOW(), NOW()
),
(
    'Retail Staff',
    'staff@smartretail.local',
    'TEMP_HASH_REPLACE_BEFORE_LOGIN',
    (SELECT role_id FROM roles WHERE role_name = 'Staff'),
    1, NULL, NOW(), NOW()
);

SELECT user_id, full_name, email, role_id, is_active
FROM users;

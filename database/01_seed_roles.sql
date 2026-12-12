
USE mydb;

-- Insert default user roles
INSERT INTO roles (role_name, description, created_at)
VALUES
    ('Admin', 'Full access to the retail management system', NOW()),
    ('Staff', 'Access to daily retail operations', NOW());

-- Verify inserted roles
SELECT * FROM roles;

# Smart Retail — Database Design & Data Dictionary

## 1. Categories Table

Stores the different categories under which products are organised.

| Column | Data Type | Key | Description |
|---|---|---|---|
| category_id | INT | PK | Unique category identifier |
| category_name | VARCHAR(100) | UNIQUE | Category name |
| description | VARCHAR(255) | — | Category description |
| is_active | BOOLEAN | — | Category status |
| created_at | DATETIME | — | Creation date |

---

## 2. Products Table

Stores information about the products managed by the retail business.

| Column | Data Type | Key | Description |
|---|---|---|---|
| product_id | INT | PK | Unique product identifier |
| sku | VARCHAR(50) | UNIQUE | Unique product code |
| product_name | VARCHAR(150) | — | Product name |
| description | TEXT | — | Product description |
| category_id | INT | FK | References Categories |
| unit_of_measure | VARCHAR(20) | — | Piece, kg, litre, etc. |
| selling_price | DECIMAL(12,2) | — | Current selling price |
| reorder_level | DECIMAL(12,3) | — | Minimum desired stock level |
| is_active | BOOLEAN | — | Product availability |
| created_at | DATETIME | — | Creation date |
| updated_at | DATETIME | — | Last update |

---

## 3. Suppliers Table

Stores information about suppliers from whom the business purchases products.

| Column | Data Type | Key | Description |
|---|---|---|---|
| supplier_id | INT | PK | Unique supplier identifier |
| supplier_name | VARCHAR(150) | — | Supplier name |
| contact_person | VARCHAR(100) | — | Contact person |
| email | VARCHAR(254) | — | Supplier email address |
| phone | VARCHAR(30) | — | Supplier contact number |
| address | TEXT | — | Supplier address |
| is_active | BOOLEAN | — | Supplier status |
| created_at | DATETIME | — | Creation date |
| updated_at | DATETIME | — | Last update |

---

## 4. Purchase Orders Table

Stores the main information about purchases made from suppliers.

| Column | Data Type | Key | Description |
|---|---|---|---|
| purchase_order_id | INT | PK | Unique purchase order identifier |
| po_number | VARCHAR(30) | UNIQUE | Purchase order reference |
| supplier_id | INT | FK | References Suppliers |
| order_date | DATE | — | Date of purchase order |
| expected_delivery_date | DATE | — | Expected delivery date |
| status | VARCHAR(20) | — | Purchase order status |
| notes | TEXT | — | Additional information |
| created_at | DATETIME | — | Creation date |
| updated_at | DATETIME | — | Last update |

### Purchase Order Status Values

- draft
- placed
- partially_received
- received
- cancelled

---

## 5. Purchase Order Items Table

Stores individual products included in each purchase order.

| Column | Data Type | Key | Description |
|---|---|---|---|
| purchase_order_item_id | INT | PK | Unique purchase item identifier |
| purchase_order_id | INT | FK | References Purchase Orders |
| product_id | INT | FK | References Products |
| quantity_ordered | DECIMAL(12,3) | — | Total quantity ordered |
| quantity_received | DECIMAL(12,3) | — | Cumulative quantity received |
| unit_cost | DECIMAL(12,2) | — | Purchase cost per unit |

### Important Design Decision

Purchase costs are stored in Purchase Order Items instead of Products because the purchase cost of a product can change between different orders.

Stock will increase only when goods are actually received, not when a purchase order is created.

Partial deliveries are supported.

---

## 6. Sales Orders Table

Stores the main information about sales transactions.

| Column | Data Type | Key | Description |
|---|---|---|---|
| sales_order_id | INT | PK | Unique sales order identifier |
| order_number | VARCHAR(30) | UNIQUE | Unique sales order reference |
| sale_datetime | DATETIME | — | Date and time of sale |
| status | VARCHAR(20) | — | Sales order status |
| subtotal | DECIMAL(12,2) | — | Amount before discount and tax |
| discount_amount | DECIMAL(12,2) | — | Discount applied |
| tax_amount | DECIMAL(12,2) | — | Applicable tax |
| total_amount | DECIMAL(12,2) | — | Final order amount |
| notes | TEXT | — | Additional information |
| created_at | DATETIME | — | Creation date |
| updated_at | DATETIME | — | Last update |

### Sales Order Status Values

- draft
- completed
- cancelled

---

## 7. Sales Order Items Table

Stores individual products included in each sales order.

| Column | Data Type | Key | Description |
|---|---|---|---|
| sales_order_item_id | INT | PK | Unique sales item identifier |
| sales_order_id | INT | FK | References Sales Orders |
| product_id | INT | FK | References Products |
| quantity | DECIMAL(12,3) | — | Quantity sold |
| unit_price | DECIMAL(12,2) | — | Selling price at the time of sale |

### Important Design Decision

The unit_price is stored in Sales Order Items because the current selling price of a product may change.

The historical sale must retain the price that was charged when the transaction occurred.

---

## 8. Inventory Balances Table

Stores the current available stock quantity for each product.

| Column | Data Type | Key | Description |
|---|---|---|---|
| product_id | INT | PK, FK | References Products |
| quantity_on_hand | DECIMAL(12,3) | — | Current stock quantity |
| updated_at | DATETIME | — | Last stock update |

### Important Design Decisions

- Each product has one inventory balance in the initial single-location system.
- Newly created products start with zero stock.
- Current stock is updated through inventory movements.
- Stock quantity is maintained separately from product details.

---

## 9. Inventory Movements Table

Maintains a complete history of stock increases and decreases.

| Column | Data Type | Key | Description |
|---|---|---|---|
| inventory_movement_id | INT | PK | Unique movement identifier |
| product_id | INT | FK | References Products |
| movement_type | VARCHAR(30) | — | Type of stock movement |
| quantity_change | DECIMAL(12,3) | — | Signed quantity change |
| quantity_before | DECIMAL(12,3) | — | Stock before movement |
| quantity_after | DECIMAL(12,3) | — | Stock after movement |
| purchase_order_item_id | INT | FK, NULL | Related purchase order item |
| sales_order_item_id | INT | FK, NULL | Related sales order item |
| reason | VARCHAR(255) | — | Reason for manual adjustment |
| created_at | DATETIME | — | Movement date and time |

### Movement Types

| Movement Type | Description |
|---|---|
| opening_stock | Initial inventory addition |
| purchase_receipt | Stock received from supplier |
| sale | Stock deducted after completed sale |
| sales_return | Stock added after a customer return |
| purchase_return | Stock deducted when goods are returned to supplier |
| adjustment | Manual stock correction |

### Important Design Decisions

- Positive quantity changes represent stock additions.
- Negative quantity changes represent stock deductions.
- Every movement must reference an existing product.
- Purchase and sales item references can be NULL for movements that do not originate from an order.
- Manual adjustments must have a reason.
- Every movement must maintain the before and after stock quantities.
- Inventory balances and movements must be updated together in a database transaction.
- Historical stock movement records should not be silently deleted or overwritten.

---

# 10. Complete Table Relationships

| Parent Table | Child Table | Relationship | Foreign Key |
|---|---|---|---|
| Categories | Products | One-to-Many | Products.category_id |
| Suppliers | Purchase Orders | One-to-Many | Purchase_Orders.supplier_id |
| Purchase Orders | Purchase Order Items | One-to-Many | Purchase_Order_Items.purchase_order_id |
| Products | Purchase Order Items | One-to-Many | Purchase_Order_Items.product_id |
| Sales Orders | Sales Order Items | One-to-Many | Sales_Order_Items.sales_order_id |
| Products | Sales Order Items | One-to-Many | Sales_Order_Items.product_id |
| Products | Inventory Balances | One-to-One | Inventory_Balances.product_id |
| Products | Inventory Movements | One-to-Many | Inventory_Movements.product_id |
| Purchase Order Items | Inventory Movements | One-to-Many | Inventory_Movements.purchase_order_item_id |
| Sales Order Items | Inventory Movements | One-to-Many | Inventory_Movements.sales_order_item_id |

### Relationship Explanation

1. One category can contain multiple products.
2. One supplier can have multiple purchase orders.
3. One purchase order can contain multiple purchase items.
4. One product can appear in multiple purchase orders.
5. One sales order can contain multiple sales items.
6. One product can appear in multiple sales orders.
7. One product has one current inventory balance.
8. One product can have multiple inventory movements.
9. One purchase item can have multiple receipt movements because partial deliveries are supported.
10. One sales item can have multiple related movements when returns or other permitted corrections occur.

---

# 11. General Database Design Decisions

1. Every table will have an appropriate primary key.
2. Foreign keys will maintain relationships between related tables.
3. Unique constraints will be applied to identifiers such as SKU, purchase order number and sales order number.
4. Monetary values will use DECIMAL data types instead of FLOAT.
5. Phone numbers will use VARCHAR data types.
6. Current stock will be maintained separately from product details.
7. Purchase costs will be recorded for individual purchase items.
8. Historical sales prices will be preserved in sales order items.
9. Stock updates will be recorded in Inventory Movements.
10. Database transactions will be used for operations that must update multiple related records together.
11. The initial application will support one business and one stock location.
12. Important operational records will be retained for reporting and auditing.

---

# 12. Important Business Rules

### Product Management

- Every product must have a unique SKU.
- Every product must belong to a valid category.
- Product prices and reorder levels cannot be negative.
- Inactive products cannot be used in new transactions.

### Purchase Management

- Every purchase order must belong to an existing supplier.
- A purchase order can contain multiple products.
- Ordered quantities must be greater than zero.
- Received quantities cannot exceed ordered quantities.
- Stock increases only when goods are received.
- Partial deliveries must be supported.

### Sales Management

- Every sales order must have a unique order number.
- Every sales item must reference an existing product.
- Sold quantities must be greater than zero.
- Sales cannot exceed available inventory.
- Stock decreases only when a sale is completed.
- Cancelled draft orders must not affect inventory.
- Historical selling prices must be preserved.
- Completed order totals must be validated against their individual items.

### Inventory Management

- Every stock movement must reference an existing product.
- Positive movements increase stock.
- Negative movements decrease stock.
- Quantity after must equal quantity before plus quantity change.
- Stock must never become negative under normal business operations.
- Manual adjustments must include a reason.
- Inventory balances and movement history must remain consistent.

---

# 14. Database Design Status

**Current Status:** Core database design in progress.

### Completed Tables

1. Categories
2. Products
3. Suppliers
4. Purchase Orders
5. Purchase Order Items
6. Sales Orders
7. Sales Order Items
8. Inventory Balances
9. Inventory Movements

### Remaining Work

- Design the Users table.
- Finalise database constraints and validation rules.
- Create the complete Entity Relationship Diagram.
- Review and validate the database design.
- Implement the database in MySQL.

## 15. Roles

**Table Name:** `roles`

**Purpose:** Stores the different roles available in the system. Initially, the system will have two roles: Admin and Staff.

| Column Name | Data Type | Key / Constraint | Description |
|---|---|---|---|
| role_id | SMALLINT | Primary Key | Unique ID for each role |
| role_name | VARCHAR(30) | UNIQUE, NOT NULL | Name of the role, such as Admin or Staff |
| description | VARCHAR(255) | NULL | Description of the role |
| created_at | DATETIME | NOT NULL | Date and time when the role was created |

**Initial Roles:**
- Admin – Manages the system, products, suppliers, users, purchases, and sales.
- Staff – Performs permitted day-to-day operations such as recording sales and handling inventory activities.

**Relationship:** One role can be assigned to multiple users.

---

## 16. Users

**Table Name:** `users`

**Purpose:** Stores the details of people who can log in to and use the Smart Retail & Inventory Intelligence Platform.

| Column Name | Data Type | Key / Constraint | Description |
|---|---|---|---|
| user_id | INT | Primary Key | Unique ID for each user |
| full_name | VARCHAR(120) | NOT NULL | Full name of the user |
| email | VARCHAR(254) | UNIQUE, NOT NULL | Email address used for login |
| password_hash | VARCHAR(255) | NOT NULL | Securely hashed user password |
| role_id | SMALLINT | Foreign Key, NOT NULL | References role_id in the roles table |
| is_active | BOOLEAN | NOT NULL | Indicates whether the user account is active |
| last_login_at | DATETIME | NULL | Date and time of the user's last login |
| created_at | DATETIME | NOT NULL | Date and time when the account was created |
| updated_at | DATETIME | NOT NULL | Date and time when the account was last updated |

**Important Notes:**
- The system will initially support Admin and Staff accounts.
- Public user registration will not be available.
- Admin users will be responsible for managing staff accounts.
- Passwords must be stored as secure password hashes, not as plain-text passwords.

**Relationship:** Each user belongs to one role, while one role can have multiple users.
# Audit Fields

## 1. Purpose

Audit fields help track which user created or performed important operations in the system. They provide accountability and make it easier to review transaction history.

## 2. Audit Fields to Be Added

| Table Name | Column Name | Data Type | Key / Constraint | Purpose |
|---|---|---|---|---|
| purchase_orders | created_by_user_id | INT | Foreign Key | Identifies the user who created the purchase order |
| sales_orders | created_by_user_id | INT | Foreign Key | Identifies the user who created the sales order |
| inventory_movements | performed_by_user_id | INT | Foreign Key, NULL allowed | Identifies the user who performed the inventory movement |

## 3. Foreign Key References

All three audit fields reference the following column:

`users.user_id`

This connects purchase orders, sales orders, and inventory movements to the users responsible for them.

## 4. Audit Relationships

- One user can create multiple purchase orders.
- One user can create multiple sales orders.
- One user can perform multiple inventory movements.
- Each purchase order and sales order records its creator.
- An inventory movement can have a user associated with it; this field may be NULL when the person responsible is unknown or the movement is system-generated.

## 5. Existing Timestamp Fields

The following timestamp fields are already included in the main table definitions and should remain there:

- `created_at` – Records when a record was created.
- `updated_at` – Records when a record was last updated.
- `last_login_at` – Records when a user last logged in.

These timestamps are different from the audit user fields because they record **when an action happened**, whereas audit user fields record **who performed it**.
 
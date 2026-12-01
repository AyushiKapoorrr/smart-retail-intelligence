# Smart Retail & Inventory Intelligence Platform
# Database Design and Data Dictionary

## 1. Categories

**Purpose:** Stores product categories.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| category_id | INT | PK | Unique category identifier |
| category_name | VARCHAR(100) | UNIQUE, NOT NULL | Category name |
| description | VARCHAR(255) | NULL | Category description |
| is_active | BOOLEAN | NOT NULL | Category status |
| created_at | DATETIME | NOT NULL | Record creation date |

---

## 2. Products

**Purpose:** Stores product information.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| product_id | INT | PK | Unique product identifier |
| sku | VARCHAR(50) | UNIQUE, NOT NULL | Unique product code |
| product_name | VARCHAR(150) | NOT NULL | Product name |
| description | TEXT | NULL | Product description |
| category_id | INT | FK, NOT NULL | References Categories.category_id |
| unit_of_measure | VARCHAR(20) | NOT NULL | Unit of measurement |
| selling_price | DECIMAL(12,2) | NOT NULL | Current selling price |
| reorder_level | DECIMAL(12,3) | NOT NULL | Minimum desired stock level |
| is_active | BOOLEAN | NOT NULL | Product availability |
| created_at | DATETIME | NOT NULL | Record creation date |
| updated_at | DATETIME | NOT NULL | Last update date |

---

## 3. Suppliers

**Purpose:** Stores supplier information.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| supplier_id | INT | PK | Unique supplier identifier |
| supplier_name | VARCHAR(150) | NOT NULL | Supplier name |
| contact_person | VARCHAR(100) | NULL | Contact person |
| email | VARCHAR(254) | NULL | Supplier email address |
| phone | VARCHAR(30) | NULL | Supplier contact number |
| address | TEXT | NULL | Supplier address |
| is_active | BOOLEAN | NOT NULL | Supplier status |
| created_at | DATETIME | NOT NULL | Record creation date |
| updated_at | DATETIME | NOT NULL | Last update date |

---

## 4. Purchase Orders

**Purpose:** Stores purchase orders created for suppliers.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| purchase_order_id | INT | PK | Unique purchase order identifier |
| po_number | VARCHAR(30) | UNIQUE, NOT NULL | Purchase order reference |
| supplier_id | INT | FK, NOT NULL | References Suppliers.supplier_id |
| order_date | DATE | NOT NULL | Purchase order date |
| expected_delivery_date | DATE | NULL | Expected delivery date |
| status | VARCHAR(20) | NOT NULL | Purchase order status |
| notes | TEXT | NULL | Additional information |
| created_by_user_id | INT | FK, NOT NULL | References Users.user_id |
| created_at | DATETIME | NOT NULL | Record creation date |
| updated_at | DATETIME | NOT NULL | Last update date |

**Allowed Status Values:**
- draft
- placed
- partially_received
- received
- cancelled

---

## 5. Purchase Order Items

**Purpose:** Stores individual products included in purchase orders.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| purchase_order_item_id | INT | PK | Unique purchase item identifier |
| purchase_order_id | INT | FK, NOT NULL | References Purchase_Orders.purchase_order_id |
| product_id | INT | FK, NOT NULL | References Products.product_id |
| quantity_ordered | DECIMAL(12,3) | NOT NULL | Quantity ordered |
| quantity_received | DECIMAL(12,3) | NOT NULL | Cumulative quantity received |
| unit_cost | DECIMAL(12,2) | NOT NULL | Purchase cost per unit |

---

## 6. Sales Orders

**Purpose:** Stores sales transaction information.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| sales_order_id | INT | PK | Unique sales order identifier |
| order_number | VARCHAR(30) | UNIQUE, NOT NULL | Sales order reference |
| sale_datetime | DATETIME | NOT NULL | Date and time of sale |
| status | VARCHAR(20) | NOT NULL | Sales order status |
| subtotal | DECIMAL(12,2) | NOT NULL | Amount before discount and tax |
| discount_amount | DECIMAL(12,2) | NOT NULL | Discount applied |
| tax_amount | DECIMAL(12,2) | NOT NULL | Applicable tax |
| total_amount | DECIMAL(12,2) | NOT NULL | Final order amount |
| notes | TEXT | NULL | Additional information |
| created_by_user_id | INT | FK, NOT NULL | References Users.user_id |
| created_at | DATETIME | NOT NULL | Record creation date |
| updated_at | DATETIME | NOT NULL | Last update date |

**Allowed Status Values:**
- draft
- completed
- cancelled

---

## 7. Sales Order Items

**Purpose:** Stores individual products included in sales orders.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| sales_order_item_id | INT | PK | Unique sales item identifier |
| sales_order_id | INT | FK, NOT NULL | References Sales_Orders.sales_order_id |
| product_id | INT | FK, NOT NULL | References Products.product_id |
| quantity | DECIMAL(12,3) | NOT NULL | Quantity sold |
| unit_price | DECIMAL(12,2) | NOT NULL | Selling price at the time of sale |

---

## 8. Inventory Balances

**Purpose:** Stores the current stock quantity of each product.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| product_id | INT | PK, FK | References Products.product_id |
| quantity_on_hand | DECIMAL(12,3) | NOT NULL | Current stock quantity |
| updated_at | DATETIME | NOT NULL | Last stock update |

---

## 9. Inventory Movements

**Purpose:** Maintains the history of stock increases and decreases.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| inventory_movement_id | INT | PK | Unique movement identifier |
| product_id | INT | FK, NOT NULL | References Products.product_id |
| movement_type | VARCHAR(30) | NOT NULL | Type of stock movement |
| quantity_change | DECIMAL(12,3) | NOT NULL | Signed quantity change |
| quantity_before | DECIMAL(12,3) | NOT NULL | Stock before movement |
| quantity_after | DECIMAL(12,3) | NOT NULL | Stock after movement |
| purchase_order_item_id | INT | FK, NULL | Related purchase order item |
| sales_order_item_id | INT | FK, NULL | Related sales order item |
| reason | VARCHAR(255) | NULL | Reason for stock adjustment |
| performed_by_user_id | INT | FK, NULL | References Users.user_id |
| created_at | DATETIME | NOT NULL | Movement date and time |

**Allowed Movement Types:**

| Movement Type | Description |
|---|---|
| opening_stock | Initial inventory addition |
| purchase_receipt | Stock received from supplier |
| sale | Stock deducted after sale |
| sales_return | Stock added after customer return |
| purchase_return | Stock deducted when goods are returned to supplier |
| adjustment | Manual stock correction |

---

## 10. Roles

**Purpose:** Stores the roles assigned to system users.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| role_id | SMALLINT | PK | Unique role identifier |
| role_name | VARCHAR(30) | UNIQUE, NOT NULL | Role name |
| description | VARCHAR(255) | NULL | Role description |
| created_at | DATETIME | NOT NULL | Record creation date |

**Initial Roles:**
- Admin
- Staff

---

## 11. Users

**Purpose:** Stores the details of users who can access the system.

| Column | Data Type | Key / Constraint | Description |
|---|---|---|---|
| user_id | INT | PK | Unique user identifier |
| full_name | VARCHAR(120) | NOT NULL | Full name |
| email | VARCHAR(254) | UNIQUE, NOT NULL | Login email address |
| password_hash | VARCHAR(255) | NOT NULL | Securely hashed password |
| role_id | SMALLINT | FK, NOT NULL | References Roles.role_id |
| is_active | BOOLEAN | NOT NULL | Account status |
| last_login_at | DATETIME | NULL | Last login date and time |
| created_at | DATETIME | NOT NULL | Account creation date |
| updated_at | DATETIME | NOT NULL | Last account update |

---

# 12. Table Relationships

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
| Roles | Users | One-to-Many | Users.role_id |
| Users | Purchase Orders | One-to-Many | Purchase_Orders.created_by_user_id |
| Users | Sales Orders | One-to-Many | Sales_Orders.created_by_user_id |
| Users | Inventory Movements | One-to-Many | Inventory_Movements.performed_by_user_id |

---

# 13. Database Design Rules and Constraints

1. Each table must have a primary key.
2. Foreign keys must maintain referential integrity between related tables.
3. SKU, purchase order number, sales order number and user email must be unique.
4. Monetary values must use DECIMAL data types.
5. Phone numbers must use VARCHAR data types.
6. Product selling prices and reorder levels must not be negative.
7. Purchase and sales quantities must be greater than zero.
8. Received quantities must not exceed ordered quantities.
9. Stock must not become negative under normal business operations.
10. Quantity after a stock movement must equal quantity before plus quantity change.
11. An inventory movement must reference either a purchase order item, a sales order item, or neither; it must not reference both.
12. Manual stock adjustments must include a reason.
13. Inventory balances and movement records must be updated within the same database transaction.
14. Historical transaction and inventory movement records must not be silently deleted or overwritten.
15. User passwords must be stored as secure password hashes.
16. The initial system will support one business and one stock location.

---

# 14. Audit Fields

Audit fields identify the users responsible for important operations.

| Table Name | Column Name | Data Type | Foreign Key Reference | Description |
|---|---|---|---|---|
| purchase_orders | created_by_user_id | INT | users.user_id | User who created the purchase order |
| sales_orders | created_by_user_id | INT | users.user_id | User who created the sales order |
| inventory_movements | performed_by_user_id | INT | users.user_id | User who performed the stock movement |

**Timestamp Fields:**

| Column Name | Description |
|---|---|
| created_at | Records when a record was created |
| updated_at | Records when a record was last updated |
| last_login_at | Records the user's last login date and time |
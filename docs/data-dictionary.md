# Smart Retail — Database Design

## 1. Categories Table

| Column | Data Type | Key | Description |
|---|---|---|---|
| category_id | INT | PK | Unique category identifier |
| category_name | VARCHAR(100) | UNIQUE | Category name |
| description | VARCHAR(255) | — | Category description |
| is_active | BOOLEAN | — | Category status |
| created_at | DATETIME | — | Creation date |

## 2. Products Table

| Column | Data Type | Key | Description |
|---|---|---|---|
| product_id | INT | PK | Unique product identifier |
| sku | VARCHAR(50) | UNIQUE | Product code |
| product_name | VARCHAR(150) | — | Product name |
| description | TEXT | — | Product description |
| category_id | INT | FK | References categories |
| unit_of_measure | VARCHAR(20) | — | Piece, kg, litre, etc. |
| selling_price | DECIMAL(12,2) | — | Selling price |
| reorder_level | DECIMAL(12,3) | — | Minimum stock level |
| is_active | BOOLEAN | — | Product availability |
| created_at | DATETIME | — | Creation date |
| updated_at | DATETIME | — | Last update |

## 3. Suppliers Table

| Column | Data Type | Key | Description |
|---|---|---|---|
| supplier_id | INT | PK | Unique supplier identifier |
| supplier_name | VARCHAR(150) | — | Supplier name |
| contact_person | VARCHAR(100) | — | Contact person |
| email | VARCHAR(254) | — | Email address |
| phone | VARCHAR(30) | — | Contact number |
| address | TEXT | — | Supplier address |
| is_active | BOOLEAN | — | Supplier status |
| created_at | DATETIME | — | Creation date |
| updated_at | DATETIME | — | Last update |

## 4. Purchase Orders Table

| Column | Data Type | Key | Description |
|---|---|---|---|
| purchase_order_id | INT | PK | Unique purchase order ID |
| po_number | VARCHAR(30) | UNIQUE | Purchase order reference |
| supplier_id | INT | FK | References suppliers |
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

## 5. Purchase Order Items Table

| Column | Data Type | Key | Description |
|---|---|---|---|
| purchase_order_item_id | INT | PK | Unique purchase item ID |
| purchase_order_id | INT | FK | References purchase_orders |
| product_id | INT | FK | References products |
| quantity_ordered | DECIMAL(12,3) | — | Quantity ordered |
| quantity_received | DECIMAL(12,3) | — | Cumulative quantity received |
| unit_cost | DECIMAL(12,2) | — | Purchase cost per unit |

## 6. Table Relationships

| Relationship | Type |
|---|---|
| Categories → Products | One-to-Many |
| Suppliers → Purchase Orders | One-to-Many |
| Purchase Orders → Purchase Order Items | One-to-Many |
| Products → Purchase Order Items | One-to-Many |

### Foreign Key Connections

- Products.category_id references Categories.category_id.
- Purchase_Orders.supplier_id references Suppliers.supplier_id.
- Purchase_Order_Items.purchase_order_id references Purchase_Orders.purchase_order_id.
- Purchase_Order_Items.product_id references Products.product_id.

## 7. Database Design Decisions

- Every product must have a unique SKU.
- Each product belongs to one category.
- A category can contain multiple products.
- Current stock will be maintained separately from product details.
- Purchase costs will be stored in purchase order items because costs may vary between purchases.
- Monetary values will use DECIMAL data types.
- Phone numbers will use VARCHAR data types.
- Purchase orders will not increase stock until goods are received.
- Partial deliveries will be supported.
- Inventory movements will maintain the history of stock changes.

## 8. Important Business Rules

1. A product cannot reference a category that does not exist.
2. A purchase order must belong to a valid supplier.
3. A purchase order can contain multiple products.
4. Quantity ordered must be greater than zero.
5. Quantity received cannot exceed quantity ordered.
6. Inventory increases when goods are received.
7. Received stock changes must be recorded in inventory movement history.

## 9. Future Database Tables

The following tables will be designed in subsequent stages:

- Sales Orders
- Sales Order Items
- Inventory Balances
- Inventory Movements
- Users

## 10. Project Status

Initial database design in progress.
## 11. Sales Orders Table

| Column | Data Type | Key | Description |
|---|---|---|---|
| sales_order_id | INT | PK | Unique sales order identifier |
| order_number | VARCHAR(30) | UNIQUE | Sales order reference |
| sale_datetime | DATETIME | — | Date and time of sale |
| status | VARCHAR(20) | — | Order status |
| subtotal | DECIMAL(12,2) | — | Amount before discount and tax |
| discount_amount | DECIMAL(12,2) | — | Discount applied |
| tax_amount | DECIMAL(12,2) | — | Applicable tax |
| total_amount | DECIMAL(12,2) | — | Final order amount |
| notes | TEXT | — | Additional information |
| created_at | DATETIME | — | Record creation date |
| updated_at | DATETIME | — | Last update |

### Sales Order Status Values

- draft
- completed
- cancelled

## 12. Sales Order Items Table

| Column | Data Type | Key | Description |
|---|---|---|---|
| sales_order_item_id | INT | PK | Unique sales item identifier |
| sales_order_id | INT | FK | References sales_orders |
| product_id | INT | FK | References products |
| quantity | DECIMAL(12,3) | — | Quantity sold |
| unit_price | DECIMAL(12,2) | — | Selling price at the time of sale |

## Additional Relationships

- Sales Orders (1) → Sales Order Items (Many)
- Products (1) → Sales Order Items (Many)

### Foreign Key Connections

- Sales_Order_Items.sales_order_id references Sales_Orders.sales_order_id.
- Sales_Order_Items.product_id references Products.product_id.

## Additional Business Rules

- Every sales order must have a unique order number.
- A sales order can contain multiple products.
- Every sales item must reference an existing product.
- Quantity sold must be greater than zero.
- Sales cannot exceed available inventory.
- Stock decreases only when an order is completed.
- Cancelled draft orders do not affect inventory.
- Completed order totals must be validated against the sales order items.
- Selling prices must be preserved at the time of sale.


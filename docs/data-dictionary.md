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
| unit_of_measure | VARCHAR(20) | — | Measurement unit |
| selling_price | DECIMAL(12,2) | — | Selling price |
| reorder_level | DECIMAL(12,3) | — | Minimum stock level |
| is_active | BOOLEAN | — | Product status |
| created_at | DATETIME | — | Creation date |
| updated_at | DATETIME | — | Last update |

## 3. Relationship

Categories (1) → Products (Many)

The category_id column in Products references category_id in Categories.

## 4. Design Decisions

- Every product has a unique SKU.
- Each product belongs to one category.
- Current stock will be maintained separately.
- Purchase costs will be stored in purchase order items.
- Monetary values will use DECIMAL data types.

## Status

Initial database design in progress.
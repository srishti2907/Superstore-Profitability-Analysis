PRAGMA foreign_keys = ON;
CREATE TABLE customers (customer_id TEXT PRIMARY KEY, segment TEXT NOT NULL);
CREATE TABLE products (product_key INTEGER PRIMARY KEY, product_id TEXT NOT NULL, product_name TEXT NOT NULL, category TEXT NOT NULL, sub_category TEXT NOT NULL, UNIQUE(product_id, product_name));
CREATE TABLE orders (order_id TEXT PRIMARY KEY, customer_id TEXT NOT NULL REFERENCES customers(customer_id), order_date TEXT NOT NULL, ship_date TEXT NOT NULL, ship_mode TEXT NOT NULL, region TEXT NOT NULL, state TEXT NOT NULL);
CREATE TABLE order_items (row_id INTEGER PRIMARY KEY, order_id TEXT NOT NULL REFERENCES orders(order_id), product_key INTEGER NOT NULL REFERENCES products(product_key), sales REAL NOT NULL, quantity INTEGER NOT NULL, discount REAL NOT NULL, profit REAL NOT NULL);

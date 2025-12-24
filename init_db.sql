CREATE TABLE clients (
    client_id INTEGER PRIMARY KEY AUTOINCREMENT,
    client_name TEXT,
    client_email TEXT,
    client_phone TEXT,
    UNIQUE(client_name, client_email, client_phone)
);

CREATE TABLE sellers (
    seller_id INTEGER PRIMARY KEY AUTOINCREMENT,
    seller_name TEXT,
    seller_position TEXT,
    UNIQUE(seller_name, seller_position)
);

CREATE TABLE warehouses (
    warehouse_id INTEGER PRIMARY KEY AUTOINCREMENT,
    warehouse_name TEXT,
    warehouse_address TEXT,
    warehouse_capacity INTEGER,
    warehouse_shelves INTEGER,
    UNIQUE(warehouse_name, warehouse_address)
);

CREATE TABLE models (
    model_id INTEGER PRIMARY KEY AUTOINCREMENT,
    model_name TEXT,
    category TEXT,
    brand TEXT,
    size TEXT,
    color TEXT,
    UNIQUE(model_name, category, brand, size, color)
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    order_date TEXT,
    client_id INTEGER,
    model_id INTEGER,
    price REAL,
    quantity INTEGER,
    seller_id INTEGER,
    warehouse_id INTEGER,
    FOREIGN KEY(client_id) REFERENCES clients(client_id),
    FOREIGN KEY(model_id) REFERENCES models(model_id),
    FOREIGN KEY(seller_id) REFERENCES sellers(seller_id),
    FOREIGN KEY(warehouse_id) REFERENCES warehouses(warehouse_id)
);

PRAGMA foreign_keys = ON;

CREATE TABLE stores (
    store_id TEXT PRIMARY KEY,
    store_name TEXT NOT NULL,
    city TEXT NOT NULL,
    zone_type TEXT,
    active_riders INTEGER,
    sla_target_min INTEGER,
    monthly_rent_inr INTEGER
);

CREATE TABLE products (
    product_id TEXT PRIMARY KEY,
    product_name TEXT NOT NULL,
    category TEXT NOT NULL,
    mrp_inr INTEGER,
    unit_cost_inr REAL,
    weight_grams INTEGER,
    is_perishable TEXT
);

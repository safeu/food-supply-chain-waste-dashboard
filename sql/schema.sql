CREATE TABLE dim_country (
    m49_code INTEGER PRIMARY KEY,
    country TEXT NOT NULL
);

CREATE TABLE dim_commodity(
    cpc_code TEXT PRIMARY KEY,
    commodity TEXT NOT NULL
);

CREATE TABLE dim_stage(
    stage_id INTEGER PRIMARY KEY,
    food_supply_stage TEXT NOT NULL
);

CREATE TABLE fact_food_loss(
    loss_id INTEGER PRIMARY KEY AUTOINCREMENT,
    m49_code INTEGER NOT NULL REFERENCES dim_country(m49_code),
    cpc_code TEXT NOT NULL REFERENCES dim_commodity(cpc_code),
    stage_id INTEGER NOT NULL REFERENCES dim_stage(stage_id),
    year INTEGER NOT NULL,
    loss_percentage REAL NOT NULL,
    method_data_collection TEXT
);
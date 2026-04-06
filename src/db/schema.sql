-- Database schema for supply chain risk data

CREATE TABLE IF NOT EXISTS countries (
    id INTEGER PRIMARY KEY,
    code TEXT UNIQUE NOT NULL,  -- ISO 3-letter code
    name TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS trade_flows (
    id INTEGER PRIMARY KEY,
    year INTEGER NOT NULL,
    reporter_id INTEGER REFERENCES countries(id),
    partner_id INTEGER REFERENCES countries(id),
    commodity_code TEXT,
    trade_value REAL,
    quantity REAL,
    unit TEXT
);

CREATE TABLE IF NOT EXISTS gdelt_events (
    id INTEGER PRIMARY KEY,
    date TEXT,
    source_country TEXT,
    target_country TEXT,
    event_type INTEGER,
    tone REAL,
    url TEXT
);

CREATE TABLE IF NOT EXISTS news_articles (
    id INTEGER PRIMARY KEY,
    date TEXT,
    title TEXT,
    content TEXT,
    source TEXT,
    sentiment_score REAL,
    supply_chain_related BOOLEAN
);

CREATE TABLE IF NOT EXISTS worldbank_indicators (
    id INTEGER PRIMARY KEY,
    country_id INTEGER REFERENCES countries(id),
    indicator_code TEXT,
    year INTEGER,
    value REAL
);
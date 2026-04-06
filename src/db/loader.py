"""Database loader utilities."""
import sqlite3
from pathlib import Path

DB_PATH = Path(__file__).parent.parent.parent / "data" / "db" / "supply_chain.db"

def get_conn():
    return sqlite3.connect(DB_PATH)

def init_db():
    """Initialize database with schema."""
    schema_path = Path(__file__).parent / "schema.sql"
    conn = get_conn()
    with open(schema_path) as f:
        conn.executescript(f.read())
    conn.close()
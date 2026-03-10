import os
import logging
from contextlib import contextmanager

import psycopg2
from psycopg2 import pool
from dotenv import load_dotenv

load_dotenv()

logger = logging.getLogger(__name__)

DATABASE_URL = os.getenv(
    "DATABASE_URL",
    "postgresql://velvetpulse:velvetpulse@localhost:5432/velvetpulse",
)

_pool: pool.SimpleConnectionPool | None = None


def get_pool() -> pool.SimpleConnectionPool:
    global _pool
    if _pool is None or _pool.closed:
        try:
            _pool = pool.SimpleConnectionPool(1, 10, DATABASE_URL)
            logger.info("Database connection pool created")
        except psycopg2.OperationalError:
            logger.warning("Could not connect to database – running in offline mode")
            raise
    return _pool


@contextmanager
def get_connection():
    """Yield a psycopg2 connection from the pool, returning it on exit."""
    p = get_pool()
    conn = p.getconn()
    try:
        yield conn
    finally:
        p.putconn(conn)


def fetch_all(query: str, params: tuple | None = None) -> list[dict]:
    """Execute a read-only query and return rows as dicts."""
    try:
        with get_connection() as conn:
            with conn.cursor() as cur:
                cur.execute(query, params)
                cols = [desc[0] for desc in cur.description]
                return [dict(zip(cols, row)) for row in cur.fetchall()]
    except Exception:
        logger.exception("DB query failed")
        return []


def fetch_one(query: str, params: tuple | None = None) -> dict | None:
    """Execute a read-only query and return a single row as dict."""
    try:
        with get_connection() as conn:
            with conn.cursor() as cur:
                cur.execute(query, params)
                row = cur.fetchone()
                if row is None:
                    return None
                cols = [desc[0] for desc in cur.description]
                return dict(zip(cols, row))
    except Exception:
        logger.exception("DB query failed")
        return None


def close_pool():
    global _pool
    if _pool and not _pool.closed:
        _pool.closeall()
        _pool = None

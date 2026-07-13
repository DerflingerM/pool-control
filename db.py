from contextlib import contextmanager

import pymysql
from dotenv import load_dotenv

load_dotenv()

import config


def db_connect():
    return pymysql.connect(
        host=config.DB_HOST,
        port=config.DB_PORT,
        user=config.DB_USER,
        password=config.DB_PASSWORD,
        database=config.DB_NAME,
        charset="utf8mb4",
        cursorclass=pymysql.cursors.DictCursor,
        autocommit=False,
        connect_timeout=config.DB_CONNECT_TIMEOUT_SECONDS,
    )


@contextmanager
def db_cursor():
    connection = db_connect()

    try:
        with connection.cursor() as cursor:
            yield cursor
        connection.commit()

    except Exception:
        connection.rollback()
        raise

    finally:
        connection.close()


def test_connection():
    with db_cursor() as cursor:
        cursor.execute("""
            SELECT
                DATABASE() AS database_name,
                VERSION() AS database_version,
                NOW() AS database_time
        """)
        return cursor.fetchone()

from pathlib import Path

import psycopg2
from dotenv import dotenv_values
from sqlalchemy import URL, create_engine


def criar_engine():
    config = dotenv_values(Path(__file__).with_name(".env"))
    url = URL.create(
        "postgresql+psycopg2",
        username=config.get("DB_USER", "postgres"),
        password=config.get("DB_PASS"),
        host=config.get("DB_HOST", "localhost"),
        port=int(config.get("DB_PORT", "5432")),
        database=config.get("DB_NAME", "protecao_animal"),
    )
    return create_engine(
        url, module=psycopg2, pool_pre_ping=True, connect_args={"connect_timeout": 5}
    )

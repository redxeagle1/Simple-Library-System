from pathlib import Path
import os

import oracledb
from dotenv import load_dotenv
from sqlalchemy import URL, create_engine, text
from sqlalchemy.exc import SQLAlchemyError
load_dotenv(".env") # loading the environment


connection_url = URL.create(
    drivername="oracle+oracledb",
    username=f"{os.getenv("USER_NAME")}",
    password=f"{os.getenv("USER_PWD")}",
    host="localhost",
    port=1521,
    query={"service_name": "freepdb1"},
)



engine = create_engine(connection_url)

try:
    with engine.connect() as conn:
        result = conn.execute(text("SELECT 1 FROM dual")).scalar()
        if result == 1:
            print("Connection successful!")
except SQLAlchemyError as e:
    print(f"Connection failed: {e}")


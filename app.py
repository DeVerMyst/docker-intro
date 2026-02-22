import os

from dotenv import load_dotenv

load_dotenv(dotenv_path=".env")

db_host = os.getenv("DB_HOST")

print(db_host)



from sqlalchemy import create_engine # puerto entre la db y python
from sqlalchemy.orm import sessionmaker, declarative_base

DATABASE_URL = "sqlite:///servidores_db.db"

engine = create_engine(DATABASE_URL, connect_args={"check_same_thread": False})

SessionLocal = sessionmaker(bind=engine)

Base = declarative_base()
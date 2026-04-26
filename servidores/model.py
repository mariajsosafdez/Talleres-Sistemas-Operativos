from sqlalchemy import Column, Integer, String, Float, DateTime, func
from database import Base

class Product(Base):
    __tablename__ = "products"

    id = Column(Integer, primary_key=True, index=True)
    name = Column(String)
    price = Column(Float)
created_at = Column(DateTime, server_default=func.now())

#Representa la db 
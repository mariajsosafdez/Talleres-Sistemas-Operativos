from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session
from database import SessionLocal
from model import Product


router = APIRouter()

def get_db():
    db = SessionLocal()
    try:
        yield db
    finally:
        db.close()

#Abre la sesion dentro de la db y tira query

@router.get("/products")
def get_products(db: Session = Depends(get_db)):
    return db.query(Product).all()
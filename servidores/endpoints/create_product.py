from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session
from database import SessionLocal
from model import Product
from schemas import ProductCreate

router = APIRouter() #crea un grupo de endpoints 

def get_db():
    db = SessionLocal()
    try:
        yield db
    finally:
        db.close()


@router.post("/products") #genera un endpoint que le manda los datos a la db 
def create_products(products: list[ProductCreate], db: Session = Depends(get_db)):

    new_products = []

    for product in products:
        p = Product(name=product.name, price=product.price)
        db.add(p)
        new_products.append(p)

    db.commit()

    return new_products

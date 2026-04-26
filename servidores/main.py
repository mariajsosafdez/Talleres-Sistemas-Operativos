from fastapi import FastAPI
from endpoints import create_product, get_product

app = FastAPI() #Crea la app web 

app.include_router(create_product.router)
app.include_router(get_product.router)
#le dice a la app que incluya esos endpoints 
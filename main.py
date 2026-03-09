from fastapi import FastAPI
from database import engine, SessionLocal
from models import Base, Customer

app = FastAPI()

Base.metadata.create_all(bind=engine)

@app.get("/")
def home():
    return {"message": "Sales CRM API Running"}

@app.post("/customer")
def create_customer(name: str, email: str, phone: str):
    db = SessionLocal()
    customer = Customer(name=name, email=email, phone=phone)
    db.add(customer)
    db.commit()
    return {"message": "Customer created"}

@app.get("/customers")
def list_customers():
    db = SessionLocal()
    data = db.query(Customer).all()
    return data
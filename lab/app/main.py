from fastapi import FastAPI, HTTPException
from pydantic import BaseModel
from typing import Dict

app = FastAPI(title="Employee Management Service", version="1.0.0")

class Employee(BaseModel):
    id: str
    name: str
    department: str
    role: str

DB: Dict[str, Employee] = {
    "E001": Employee(id="E001", name="Asha Rao", department="Engineering", role="Tech Lead"),
}

@app.get("/healthz")
def healthz(): return {"status": "ok"}

@app.get("/readyz")
def readyz(): return {"status": "ready", "records": len(DB)}

@app.get("/employees")
def list_employees(): return list(DB.values())

@app.post("/employees", status_code=201)
def create_employee(emp: Employee):
    if emp.id in DB:
        raise HTTPException(status_code=409, detail="Employee already exists")
    DB[emp.id] = emp
    return emp

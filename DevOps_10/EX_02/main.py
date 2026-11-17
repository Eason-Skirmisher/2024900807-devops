"""Shop API: the small app of the course "System administration to DevOps".

You do not need to change this file. Your job is to install it, run it,
keep it alive, and find why it does not answer.
"""
import logging
import os
import sys

from fastapi import FastAPI, HTTPException
from pydantic import BaseModel, Field
from sqlalchemy import Float, ForeignKey, Integer, String, create_engine, func, select
from sqlalchemy.orm import DeclarativeBase, Mapped, Session, mapped_column

# ---- Config: read from environment variables (see README.md) ----
APP_ENV = os.getenv("APP_ENV", "dev")
LOG_FILE = os.getenv("LOG_FILE", "shop.log")
DATABASE_URL = os.getenv("DATABASE_URL", "sqlite:///shop.db")

# ---- Logs: one line per event, in LOG_FILE and on stdout (journalctl reads stdout) ----
log = logging.getLogger("shop")
log.setLevel(logging.INFO)
_fmt = logging.Formatter("%(asctime)s %(levelname)s %(message)s", "%Y-%m-%d %H:%M:%S")
for _handler in (logging.FileHandler(LOG_FILE), logging.StreamHandler(sys.stdout)):
    _handler.setFormatter(_fmt)
    log.addHandler(_handler)


# ---- Database ----
class Base(DeclarativeBase):
    pass


class Product(Base):
    __tablename__ = "products"
    id: Mapped[int] = mapped_column(Integer, primary_key=True)
    name: Mapped[str] = mapped_column(String(100))
    price: Mapped[float] = mapped_column(Float)


class Order(Base):
    __tablename__ = "orders"
    id: Mapped[int] = mapped_column(Integer, primary_key=True)
    product_id: Mapped[int] = mapped_column(ForeignKey("products.id"))
    quantity: Mapped[int] = mapped_column(Integer)


PRODUCTS = [
    (1, "Green tea", 4.5),
    (2, "Black tea", 4.0),
    (3, "Coffee", 3.5),
    (4, "Jasmine tea", 5.0),
    (5, "Oolong tea", 6.0),
]

_connect_args = {"check_same_thread": False} if DATABASE_URL.startswith("sqlite") else {}
engine = create_engine(DATABASE_URL, connect_args=_connect_args)
Base.metadata.create_all(engine)

with Session(engine) as _db:
    if _db.scalar(select(func.count()).select_from(Product)) == 0:
        _db.add_all([Product(id=i, name=n, price=p) for i, n, p in PRODUCTS])
        _db.commit()

log.info("started env=%s database=%s", APP_ENV, DATABASE_URL)


# ---- API ----
app = FastAPI(title="Shop API", version="1.0")


class OrderIn(BaseModel):
    product_id: int
    quantity: int = Field(gt=0)


def as_dict(p: Product) -> dict:
    return {"id": p.id, "name": p.name, "price": p.price}


@app.get("/health")
def health():
    """Is the API alive?"""
    return {"status": "ok", "env": APP_ENV}


@app.get("/products")
def list_products():
    """All the products."""
    with Session(engine) as db:
        return [as_dict(p) for p in db.scalars(select(Product).order_by(Product.id))]


@app.get("/products/{product_id}")
def get_product(product_id: int):
    """One product, or 404."""
    with Session(engine) as db:
        p = db.get(Product, product_id)
        if p is None:
            log.warning("product not found id=%s", product_id)
            raise HTTPException(status_code=404, detail="Product not found")
        return as_dict(p)


@app.post("/orders", status_code=201)
def create_order(order: OrderIn):
    """Create an order. Body: {"product_id": 1, "quantity": 2}"""
    with Session(engine) as db:
        if db.get(Product, order.product_id) is None:
            log.error("order failed: product=%s does not exist", order.product_id)
            raise HTTPException(status_code=404, detail="Product not found")
        db.add(Order(product_id=order.product_id, quantity=order.quantity))
        db.commit()
    log.info("order product=%s quantity=%s", order.product_id, order.quantity)
    return {"ok": True}


@app.get("/orders")
def count_orders():
    """How many orders?"""
    with Session(engine) as db:
        return {"count": db.scalar(select(func.count()).select_from(Order))}
# version 1.1

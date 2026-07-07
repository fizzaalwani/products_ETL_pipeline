from sqlalchemy import create_engine
import pandas as pd
from dotenv import load_dotenv
import os


load_dotenv()
DB_PASS = os.getenv("DB_PASS")

engine = create_engine(
    f"mysql+pymysql://root:{DB_PASS}@localhost:3306/ecommerce"
)

products=pd.read_csv("data/products_clean.csv")
tags=pd.read_csv("data/tags_clean.csv")
reviews=pd.read_csv("data/reviews_clean.csv")
images=pd.read_csv("data/images_clean.csv")

with engine.connect() as conn:
    print("Connected!")



with engine.begin() as conn:
    products.to_sql("products", conn, if_exists="append", index=False)
    reviews.to_sql("reviews", conn, if_exists="append", index=False)
    tags.to_sql("tags", conn, if_exists="append", index=False)
    images.to_sql("images", conn, if_exists="append", index=False)



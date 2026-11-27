import csv
import os
from pathlib import Path

import psycopg2
from dotenv import load_dotenv

load_dotenv()

DATA_DIR = Path(__file__).parent / "data" / "raw"

FILES = {
    "orders": "olist_orders_dataset.csv",
    "order_items": "olist_order_items_dataset.csv",
    "order_payments": "olist_order_payments_dataset.csv",
    "order_reviews": "olist_order_reviews_dataset.csv",
    "customers": "olist_customers_dataset.csv",
    "sellers": "olist_sellers_dataset.csv",
    "products": "olist_products_dataset.csv",
    "geolocation": "olist_geolocation_dataset.csv",
    "product_category_translation": "product_category_name_translation.csv",
}



def create_new_table(cur, table, path):
    with open(path, encoding="utf-8-sig") as f:
        header = next(csv.reader(f))
        print(table, repr(header[0]))
    cols = ", ".join(f'"{c}" TEXT' for c in header)
    cur.execute(f"CREATE TABLE IF NOT EXISTS {table} ({cols})")

def main():
    conn = psycopg2.connect(
        host=os.environ['DB_HOST'],
        dbname=os.environ['DB_NAME'],
        user=os.environ['DB_USER'],
        password=os.environ['DB_PASSWORD'],
        port=os.environ['DB_PORT']
        )
    with conn:
        with conn.cursor() as cur:
            create_new_table(cur=cur, table="raw.orders", path="./data/raw/product_category_name_translation.csv")



if __name__ == '__main__':
    main()

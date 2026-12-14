import os
import duckdb
import numpy as np
import pandas as pd
import streamlit as st

# เชื่อมต่อฐานข้อมูล DuckDB
DB_PATH = "northwind_dw.duckdb"


def query(sql):
    con = duckdb.connect(DB_PATH, read_only=True)
    try:
        return con.execute(sql).df()
    finally:
        con.close()


st.title("Northwind Data Warehouse")

st.title(
    "Hello World: This is my first Streamlit app: Panadda Tappoomee"
    " Id(683020583-2)"
)

st.caption(f"กำลังเชื่อมต่อไฟล์: `{os.path.abspath(DB_PATH)}`")

# ดึงรายชื่อตารางจากฐานข้อมูล
tables = query("""
select table_schema as schema,
table_name as "table",
table_type as type
from information_schema.tables
where table_schema in
('raw', 'staging', 'warehouse')
""")

row_counts = []
for schema, table in zip(tables["schema"], tables["table"]):
    cnt = query(f"""
    select count(*) as n
    from {schema}."{table}"
    """)["n"].iloc[0]
    row_counts.append(int(cnt))

tables["rows"] = row_counts
st.dataframe(tables, hide_index=True)

names = [f"{s}.{t}" for s, t in zip(tables["schema"], tables["table"])]
selected = st.selectbox("เลือกตาราง", names)
limit = st.slider(
    "จํานวนแถวที่แสดง",
    min_value=5,
    max_value=100,
    value=10,
    step=5,
)
schema, table = selected.split(".")
st.dataframe(
    query(f"""
    select * from {schema}."{table}"
    limit {limit}
    """),
    hide_index=True,
)
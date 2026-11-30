from pathlib import Path

import duckdb

ROOT = Path(__file__).resolve().parents[1]


def load_modeling_data():
    tables = [
        "orders",
        "order_reviews",
        "order_items",
        "customers",
        "products",
    ]

    with duckdb.connect(":memory:") as conn:
        conn.execute("CREATE SCHEMA olist")

        for table in tables:
            path = ROOT / "data" / f"{table}.csv"

            conn.execute(
                f"CREATE TABLE olist.{table} AS "
                "SELECT * FROM read_csv_auto(?, header=true)",
                [str(path)],
            )

        query = (ROOT / "src/sql/modeling_data.sql").read_text()
        return conn.execute(query).df()


if __name__ == "__main__":
    df = load_modeling_data()

    print("Total rows:", len(df))
    print("Unique orders:", df["order_id"].nunique())
    print("Duplicates:", df["order_id"].duplicated().sum())
    print("Low-review orders:", df["low_review"].sum())
    print("Low-review rate:", round(df["low_review"].mean() * 100, 2))

    assert len(df) == 95832
    assert df["order_id"].is_unique
    assert df["low_review"].sum() == 12273

    print("All validation checks passed.")


import pandas as pd
from pathlib import Path

source = Path("data/processed/order_reviews_clean.csv")
output = Path("data/processed/order_reviews_mysql.csv")

df = pd.read_csv(source, dtype=str, keep_default_na=False)

df.to_csv(
    output,
    index=False,
    encoding="utf-8",
    quoting=1,
    lineterminator="\n"
)

print("Original records:", len(df))
print("Exported records:", len(pd.read_csv(output)))
print("Output file:", output)

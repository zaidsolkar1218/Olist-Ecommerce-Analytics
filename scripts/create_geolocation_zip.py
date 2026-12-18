
import pandas as pd
from pathlib import Path

PROJECT_DIR = Path(__file__).resolve().parent.parent
PROCESSED_DIR = PROJECT_DIR / "data" / "processed"

input_file = PROCESSED_DIR / "geolocation_clean.csv"
output_file = PROCESSED_DIR / "geolocation_zip.csv"

print("Reading geolocation data...")

geo = pd.read_csv(input_file)

# Exclude invalid coordinates for geographic calculations
geo = geo[geo["invalid_coordinate_flag"] == 0].copy()

def get_mode(series):
    modes = series.dropna().mode()
    return modes.iloc[0] if not modes.empty else None

print("Creating ZIP-level lookup...")

geo_zip = (
    geo.groupby("geolocation_zip_code_prefix")
    .agg(
        geolocation_lat=("geolocation_lat", "median"),
        geolocation_lng=("geolocation_lng", "median"),
        geolocation_city=("geolocation_city", get_mode),
        geolocation_state=("geolocation_state", get_mode),
        state_conflict_flag=("state_conflict_flag", "max"),
        likely_state_error_flag=("likely_state_error_flag", "max")
    )
    .reset_index()
)

geo_zip["invalid_coordinate_flag"] = 0

columns = [
    "geolocation_zip_code_prefix",
    "geolocation_lat",
    "geolocation_lng",
    "geolocation_city",
    "geolocation_state",
    "invalid_coordinate_flag",
    "state_conflict_flag",
    "likely_state_error_flag"
]

geo_zip = geo_zip[columns]

geo_zip.to_csv(output_file, index=False, encoding="utf-8")

print("\nSUCCESS!")
print("Original valid records:", len(geo))
print("ZIP-level records:", len(geo_zip))
print("Unique ZIP prefixes:", geo_zip["geolocation_zip_code_prefix"].nunique())
print("Output file:", output_file)

from pathlib import Path
from io import StringIO
import pandas as pd
import requests

url = "https://ec.europa.eu/eurostat/api/dissemination/sdmx/2.1/data/nama_10r_2hhinc"
params = {"format": "SDMX-CSV", "startPeriod": "2015"}
tag = "eurostat_nama_10r_2hhinc"
filename = "income_raw_DE.csv"

response = requests.get(url, params=params, timeout=180)
response.raise_for_status()

df = pd.read_csv(StringIO(response.text))
df["source_tag"] = tag

output_dir = Path("data/raw")
output_dir.mkdir(parents=True, exist_ok=True)
df.to_csv(output_dir / filename, index=False)
print("SAVED:", df.shape)
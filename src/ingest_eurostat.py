from pathlib import Path
import pandas as pd
import requests

url = "https://api.worldbank.org/v2/country/DE/indicator/SL.UEM.TOTL.ZS"
params = {"format": "JSON","per_page":100}

response = requests.get(url, params=params, timeout=30)
response.raise_for_status()
raw_data = response.json()


df = pd.DataFrame(raw_data[1])
df["source_tag"] = "unemployment_germany"

output_dir = Path("data/raw")
output_dir.mkdir(parents=True, exist_ok=True)
df.to_csv(output_dir / "unemployment_raw_DE.csv", index=False)
print("SAVED:", df.shape)
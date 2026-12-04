import pandas as pd

df = pd.read_csv("data/raw/unemployment_raw_DE.csv")

df = df[
    (df["sex"] == "T")
    & (df["age"] == "Y15-74")
    & (df["isced11"] == "TOTAL")
    & (df["geo"].str.len() == 3)
    & (df["geo"].str.startswith("DE"))
]

print(df.shape)
print(df[["geo", "TIME_PERIOD", "OBS_VALUE"]].head(10))
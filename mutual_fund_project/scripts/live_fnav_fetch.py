import requests
import pandas as pd

url = "https://api.mfapi.in/mf/125497"

response = requests.get(url)

data = response.json()

print(data["meta"])

nav = pd.DataFrame(data["data"])

nav.head()

nav.to_csv(
    "../mutual_fund_project/data/raw/HDFC_Top100_NAV.csv",
    index=False
)

scheme_codes = {
    "SBI_Bluechip":119551,
    "ICICI_Bluechip":120503,
    "Nippon_LargeCap":118632,
    "Axis_Bluechip":119092,
    "Kotak_Bluechip":120841
}

for name, code in scheme_codes.items():

    url = f"https://api.mfapi.in/mf/{code}"

    r = requests.get(url)

    data = r.json()

    nav = pd.DataFrame(data["data"])

    nav.to_csv(
        f"../mutual_fund_project/data/raw/{name}.csv",
        index=False
    )

    print(name, "Downloaded")


master = pd.read_csv("../mutual_fund_project/data/raw/01_fund_master - 01_fund_master.csv")
history = pd.read_csv("../mutual_fund_project/data/raw/02_nav_history - 02_nav_history.csv")

print(master["fund_house"].unique())

print(master["category"].unique())

print(master["sub_category"].unique())

print(master["risk_category"].unique())


master_codes = set(master["amfi_code"])

history_codes = set(history["amfi_code"])

missing = master_codes - history_codes

print("Missing codes:", len(missing))


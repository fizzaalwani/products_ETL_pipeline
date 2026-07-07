import requests
import json


res=requests.get("https://dummyjson.com/products")
data=res.json()

with open("data/products.json","w") as f:
    json.dump(data,f, indent=4)
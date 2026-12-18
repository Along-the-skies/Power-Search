from fastapi import FastAPI
from decouple import config
from tavily import TavilyClient
import json
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent
EASTER_EGGS_FILE = BASE_DIR / "easter_eggs.json"

TAVILY_API_KEY = config("TAVILY_API_KEY")
#print("Tavily API Key loaded:", bool(TAVILY_API_KEY))
app = FastAPI()
Tavily_client = TavilyClient(api_key=TAVILY_API_KEY)

with open(EASTER_EGGS_FILE,"r",encoding="utf-8") as file:
    EASTER_EGGS = json.load(file)
    #print(EASTER_EGGS)


def find_easter_egg(query):
    for egg in EASTER_EGGS:
        if query.lower()== egg["keyword"].lower():
            return egg

    return None



@app.get("/health")
def health():
    return {"status" : "online"}

@app.get("/search")
def search(q):
    search_data = Tavily_client.search(query=q)
    easter_egg = find_easter_egg(q)
    results = []
    if easter_egg:
        results.append(easter_egg)

    results.extend([
                    {
                        "title": result["title"],
                        "url": result["url"],
                        "summary": result["content"]
                    }
                    for result in search_data["results"][:2]
                ])
    return {
        "query" : q,
        "status": "success",
        "answer": "",
        "results":results
    }
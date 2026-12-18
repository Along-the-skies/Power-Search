from fastapi import FastAPI
from decouple import config
from tavily import TavilyClient

TAVILY_API_KEY = config("TAVILY_API_KEY")
print("Tavily API Key loaded:", bool(TAVILY_API_KEY))
app = FastAPI()
Tavily_client = TavilyClient(api_key=TAVILY_API_KEY)

@app.get("/health")
def health():
    return {"status" : "online"}

@app.get("/search")
def search(q):
    search_data = Tavily_client.search(query=q)
    #print(search_data)
    return {
        "query" : q,
        "status": "success",
        "answer": "",
        "results": [
                {
                    "title": result["title"],
                    "url": result["url"],
                    "summary": result["content"]
                }
                for result in search_data["results"]
            ]
    }
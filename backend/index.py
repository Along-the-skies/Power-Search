from fastapi import FastAPI

app = FastAPI()

@app.get("/health")
def health():
    return {"status" : "online"}

@app.get("/search")
def search(q):
    return {
        "query" : q,
        "status": "success",
        "results":[]
    }
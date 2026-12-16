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
        "results": [
            {
                "title": "Vasudev Onden - GitHub",
                "url": "https://github.com/",
                "summary": "A sample developer profile result for Vasudev Onden."
            },
            {
                "title": "Vasudev Onden - Developer Portfolio",
                "url": "https://example.com/",
                "summary": "A sample portfolio result containing developer projects and information."
            }
        ]
    }
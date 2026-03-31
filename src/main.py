import os
from datetime import datetime

from fastapi import FastAPI

app = FastAPI()
PORT = int(os.getenv("PORT", 8000))


@app.get("/")
async def read_root():
    return {
        "message": "Hello from a container",
        "service": "Hello-python",
        "pod": os.getenv("POD_NAME", "unknown"),
        "time": datetime.now().strftime("%Y-%m-%d %H:%M:%S"),
    }


@app.get("/readyz")
async def readiness_check():
    return {"status": "ready"}


@app.get("/health")
async def health_check():
    return {"status": "ok"}


if __name__ == "__main__":
    import uvicorn

    print(f"Example app listening on port {PORT}!")
    uvicorn.run(app, host="0.0.0.0", port=PORT)

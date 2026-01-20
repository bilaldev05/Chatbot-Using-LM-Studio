from fastapi import FastAPI
from pydantic import BaseModel
from services.lmstudio_service import chat_with_lmstudio
from fastapi.middleware.cors import CORSMiddleware

app = FastAPI(title="Local AI Server")

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

class ChatRequest(BaseModel):
    message: str

class ChatResponse(BaseModel):
    reply: str

SYSTEM_PROMPT = {
    "role": "system",
    "content": "You are a helpful AI assistant. You specialize in Flutter, FastAPI and app development."
}

@app.post("/chat", response_model=ChatResponse)
def chat(req: ChatRequest):
    messages = [
        SYSTEM_PROMPT,
        {"role": "user", "content": req.message}
    ]

    ai_reply = chat_with_lmstudio(messages)

    return {"reply": ai_reply}

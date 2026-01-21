import requests

LM_STUDIO_URL = "http://localhost:1234/v1/chat/completions"

def chat_with_lmstudio(messages, temperature=0.1, max_tokens=1000):
    payload = {
        "model": "phi-3.5-mini-instruct",
        "messages": messages,
        "temperature": temperature,
        "max_tokens": max_tokens,
        "stream": False
    }

    response = requests.post(LM_STUDIO_URL, json=payload)
    response.raise_for_status()
    data = response.json()

    return data["choices"][0]["message"]["content"]

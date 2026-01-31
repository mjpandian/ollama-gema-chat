import os
from openai import OpenAI

# Fetch values from environment or use defaults
MODEL = os.getenv("LLM_MODEL", "gemma3:1b")
PROMPT = os.getenv("LLM_PROMPT", "Why is the sky blue?")

client = OpenAI(
    base_url = 'http://host.docker.internal:11434/v1',
    api_key='ollama',
)

stream = client.chat.completions.create(
    model=MODEL,
    messages=[{"role": "user", "content": PROMPT}],
    stream=True
)
 
for chunk in stream:
    if chunk.choices[0].delta.content is not None:
        print(chunk.choices[0].delta.content, end="", flush=True)
print()
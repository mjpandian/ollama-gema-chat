# Use a lightweight Python base
FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Install the OpenAI library
RUN pip install --no-cache-dir openai

# Copy the script
COPY app.py .

# Execute
CMD ["python", "app.py"]
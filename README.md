# Ollama-Docker Bridge 🚀
This project demonstrates how to run a Python-based OpenAI-compatible client inside a Docker container while connecting to an Ollama instance running natively on your host machine (Windows/macOS).

# 🛠 The Challenge
By default, a Docker container cannot see localhost on your host machine. This project solves that by:

Mapping host.docker.internal to the host gateway.

## Configuring Ollama to listen on all network interfaces (0.0.0.0).

📁 Project Structure
app.py: The Python client using the openai library.

Dockerfile: Builds the lightweight Python environment.

run_ollama_app.ps1: Automation script for Windows users.

## 🚀 Getting Started
1. Prerequisites
Ollama installed and running.

Docker Desktop installed.

The gemma3:1b model pulled:

Bash
ollama pull gemma3:1b
## 2. The Automatic Way (Windows)
Run the PowerShell script. It will handle the network configuration, image building, and execution in one go:

PowerShell
.\run_ollama_app.ps1
3. The Manual Way
If you prefer to run the steps yourself:

Step A: Configure Ollama
Stop Ollama and restart it with the host environment variable set to allow external connections:

PowerShell
$env:OLLAMA_HOST="0.0.0.0"
ollama serve
Step B: Build the Image

Bash
docker build -t ollama-client .
Step C: Run the Container

Bash
docker run -it --rm --add-host=host.docker.internal:host-gateway ollama-client
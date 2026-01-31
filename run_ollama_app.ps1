# 1. Ensure Ollama allows external (Docker) connections
Write-Host "Restarting Ollama with network access (0.0.0.0)..." -ForegroundColor Cyan
stop-process -name "Ollama" -ErrorAction SilentlyContinue
Start-Process "ollama" -ArgumentList "serve" -WindowStyle Hidden
$env:OLLAMA_HOST="0.0.0.0"

# 2. Wait a moment for Ollama to wake up
Start-Sleep -Seconds 2

# 3. Build the Docker Image
Write-Host "Building Docker image..." -ForegroundColor Cyan
docker build -t ollama-client .

# 4. Run the container with the host-gateway bridge
Write-Host "Running Client..." -ForegroundColor Green
docker run -it --rm `
  --add-host=host.docker.internal:host-gateway `
  -e LLM_MODEL="gemma3:1b" `
  -e LLM_PROMPT="Explain quantum physics like I'm five." `
  ollama-client
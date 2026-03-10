#!/bin/bash

# 1. Start the Ollama server in the background
ollama serve &

# 2. Wait for the server to be ready (usually takes a few seconds)
echo "Waiting for Ollama server to start..."
while ! curl -s http://localhost:11434/api/tags > /dev/null; do
  sleep 1
done

# 3. Pull the models you want (add as many as your RAM/Storage can handle)
echo "Pulling models..."
ollama pull nomic-embed-text
ollama pull tinyllama

# 4. Bring the background process to the foreground so the container stays alive
wait
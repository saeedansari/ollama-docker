# Use the official Ollama base image
FROM ollama/ollama:latest

# Install curl (required for the health check in start.sh)
RUN apt-get update && apt-get install -y curl && rm -rf /var/lib/apt/lists/*

# Set the working directory
WORKDIR /

# Copy the start script from your GitHub repo to the container
COPY start.sh /start.sh

# Make the script executable
RUN chmod +x /start.sh

# Expose the API port
EXPOSE 11434

# Set environment variables (0.0.0.0 allows external connections)
ENV OLLAMA_HOST=0.0.0.0

# Run the script
ENTRYPOINT ["/usr/bin/bash", "/start.sh"]
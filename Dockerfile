FROM python:3.12-slim

# Install Chromium + Xvfb
RUN apt-get update && apt-get install -y --no-install-recommends \
    chromium \
    xvfb \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Install Python deps as root (system-wide)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Create a non-root user
RUN useradd -m -u 1000 appuser

# Copy all code
COPY . /app/

# Ensure correct permissions
RUN chown -R appuser:appuser /app

USER appuser

RUN chmod +x /app/start.sh

EXPOSE 8080

CMD ["/app/start.sh"]

FROM python:3.12-slim

# Install Chromium, Xvfb and all required shared libraries for headless Chrome
RUN apt-get update && apt-get install -y --no-install-recommends \
    chromium \
    xvfb \
    libnss3 \
    libatk-bridge2.0-0 \
    libdrm2 \
    libxkbcommon0 \
    libxcomposite1 \
    libxdamage1 \
    libxfixes3 \
    libgbm1 \
    libasound2 \
    libpangocairo-1.0-0 \
    libgtk-3-0 \
    fonts-liberation \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Install Python deps
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy all code
COPY . /app/

RUN chmod +x /app/start.sh

EXPOSE 8080

CMD ["/app/start.sh"]

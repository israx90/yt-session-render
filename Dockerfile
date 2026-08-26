FROM python:3.12-slim

# Install Chromium + Xvfb
RUN apt-get update && apt-get install -y --no-install-recommends \
    chromium \
    xvfb \
    && rm -rf /var/lib/apt/lists/*

# Create a non-root user
RUN useradd -m -u 1000 appuser

WORKDIR /home/appuser/app

# Install Python deps
COPY requirements.txt .
RUN pip install --no-cache-dir --user -r requirements.txt

# Copy all code
COPY . /home/appuser/app/

# Ensure correct permissions
RUN chown -R appuser:appuser /home/appuser

USER appuser
ENV PATH="/home/appuser/.local/bin:${PATH}"

RUN chmod +x /home/appuser/app/start.sh

EXPOSE 8080

CMD ["/home/appuser/app/start.sh"]

# Base image
FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Copy files
COPY app/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY app/ .

# Expose port
EXPOSE 5000

# Run app
CMD ["python", "main.py"]
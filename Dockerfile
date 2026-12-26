FROM python:3.12-slim

WORKDIR /app

# Copy application files
COPY . /app

EXPOSE 3000

CMD ["python3", "-u", "server.py"]

# Lightweight base image
FROM python:3.12-slim

WORKDIR /app

# Dependencies first: this layer stays cached until requirements.txt changes
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Application code last, because it changes most often
COPY app.py .

# Run as a non-root user
RUN useradd --create-home --shell /usr/sbin/nologin appuser
USER appuser

# Documents the port the application listens on
EXPOSE 5000

CMD ["gunicorn", "--bind", "0.0.0.0:5000", "app:app"]

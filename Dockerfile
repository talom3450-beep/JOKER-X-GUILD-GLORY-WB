FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1
WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends unzip \
    && rm -rf /var/lib/apt/lists/*

# The GitHub repository should contain this Dockerfile and the project ZIP
COPY Tom-guilde2-JokerX-RAILWAY.zip /tmp/project.zip
RUN unzip -q /tmp/project.zip -d /app \
    && rm /tmp/project.zip \
    && test -f /app/app.py \
    && test -f /app/requirements.txt \
    && pip install --no-cache-dir -r /app/requirements.txt

CMD ["sh", "-c", "python app.py"]

FROM python:3.11-slim

RUN apt-get update && apt-get upgrade -y && rm -rf /var/lib/apt/lists/*
WORKDIR /app

COPY . .

RUN pip install -r requirements.txt

RUN addgroup -S app && adduser -S app -G app
RUN chown -R app:app /app
USER app
CMD ["python", "app.py"]
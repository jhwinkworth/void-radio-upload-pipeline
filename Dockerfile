FROM python:3.11-slim


RUN apt-get update && apt-get install -y ffmpeg && rm -rf /var/lib/apt/lists/*


WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt


COPY src/ ./src/


# Entrypoint is passed by Cloud Run Job (e.g. `python src/jobs/ingest.py`)
ENTRYPOINT ["python"]
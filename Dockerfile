FROM python:3.12-slim
WORKDIR /app
COPY requiriments.txt .
RUN pip install --no-cache-dir -r requeriments.txt
COPY . .
EXPOSE 5000
CMD ["gunicorn", "--blind", "0.0.0.0:5000", "--access-logfile", "-", "app:app"]
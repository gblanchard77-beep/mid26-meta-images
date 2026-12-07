FROM python:3.12-slim
WORKDIR /app
COPY app.py .
ENV DATA_DIR=/data/mid26
ENV PORT=8080
RUN mkdir -p /data/mid26
EXPOSE 8080
CMD ["python", "-u", "app.py"]

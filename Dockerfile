FROM python:3.12-slim

WORKDIR /app

COPY app/requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt

RUN groupadd -g 10001 appgroup \
    && useradd -u 10001 -g 10001 -m -s /usr/sbin/nologin appuser \
    && mkdir -p /app/data \
    && chown -R 10001:10001 /app

COPY --chown=10001:10001 app/app.py ./

USER 10001:10001
EXPOSE 8000

CMD ["python", "app.py"]

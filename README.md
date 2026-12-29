# Notes Service (Docker Lab)

Контейнеризированное веб-приложение для заметок на Flask + Waitress + SQLite.

## Сборка и запуск

    sudo docker volume create notes-data
    sudo docker build -t notes-app:v2 .
    sudo docker run -d --name notes-app \
      -p 8080:8000 \
      -v notes-data:/app/data \
      -e APP_NAME="Notes Service" \
      --cpus=0.5 \
      --memory=256m \
      --restart=unless-stopped \
      notes-app:v2

## Проверка работоспособности

    curl -i [http://127.0.0.1:8080/health](http://127.0.0.1:8080/health)

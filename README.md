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

## Команда и распределение задач

Работа выполнена на одной виртуальной машине (Ubuntu Server) с общим Git-репозиторием. Каждый участник выполнил свою практическую часть и ознакомился с остальными этапами работы.

| Участник | Вклад и выполненные операции |
| :--- | :--- |
| **Фаррахов Рудэн** | Подготовка виртуальной машины в VirtualBox, настройка сети NAT и проброса портов (`2222→22`, `8080→8000`), настройка SSH-доступа, установка и проверка работы Docker Engine (`hello-world`, `systemctl`), сбор характеристик ВМ, оформление `.gitignore`, подготовка Скриншота 1. |
| **Витухина Анастасия** | Подготовка `app/app.py`, `app/requirements.txt`, `Dockerfile` (кэширование слоёв, запуск от non-root пользователя `appuser`, `uid=10001`) и `.dockerignore`. Создание тома `notes-data`, сборка образа `notes-app:v1`, запуск контейнера с лимитами (`--cpus=0.5`, `--memory=256m`, `--restart=unless-stopped`), проверка `/health` и заметки `volume-test`, аудит через `docker ps`, `docker exec id`, `docker inspect` и `docker stats`, подготовка Скриншотов 2 и 3. |
| **Антипин Дмитрий** | Обновление приложения до версии `2.0`, сборка `notes-app:v2` и пересоздание контейнера с сохранением тома `notes-data`, проверка смены ID контейнера и сохранности данных, тестирование автозапуска после перезагрузки ВМ (`sudo reboot`, `uptime -s`, `docker ps`), оформление `README.md`, администрирование Git-репозитория и публикация на GitHub, подготовка Скриншота 4 и сборка отчёта. |

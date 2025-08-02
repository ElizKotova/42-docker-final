# 42 Docker Final Project

Проект для отслеживания посылок с использованием Go и SQLite.

## Описание

Приложение для управления посылками с возможностью:
- Регистрации новых посылок
- Изменения статуса посылок
- Изменения адреса доставки
- Удаления посылок
- Просмотра посылок клиента

## Технологии

- Go 1.22.0
- SQLite (modernc.org/sqlite)
- Docker

## Запуск

### Локально
```bash
go run main.go
```

### В Docker
```bash
docker build -t elizkotova/42-docker-final:v1 .
docker run elizkotova/42-docker-final:v1
```

## Структура проекта

- `main.go` - основная логика приложения
- `parcel.go` - интерфейсы и структуры для работы с посылками
- `parcel_test.go` - тесты
- `tracker.db` - SQLite база данных
- `Dockerfile` - конфигурация Docker образа 
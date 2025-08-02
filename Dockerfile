# Этап сборки
FROM golang:1.22.0-alpine AS builder

# Установка необходимых инструментов для сборки CGO
RUN apk add --no-cache gcc musl-dev

# Установка рабочей директории
WORKDIR /app

# Копирование файлов зависимостей
COPY go.mod go.sum ./

# Скачивание зависимостей
RUN go mod download

# Копирование исходного кода
COPY . .

# Сборка приложения
RUN CGO_ENABLED=1 GOOS=linux go build -o main .

# Финальный этап
FROM alpine:latest

# Установка необходимых пакетов для SQLite
RUN apk --no-cache add ca-certificates sqlite

# Создание пользователя для безопасности
RUN addgroup -g 1001 -S appgroup && \
    adduser -u 1001 -S appuser -G appgroup

# Установка рабочей директории
WORKDIR /app

# Копирование исполняемого файла из этапа сборки
COPY --from=builder /app/main .

# Копирование базы данных
COPY --from=builder /app/tracker.db .

# Изменение владельца файлов
RUN chown -R appuser:appgroup /app

# Переключение на непривилегированного пользователя
USER appuser

# Команда запуска приложения
CMD ["./main"]

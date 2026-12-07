# Этап 1: Сборка
FROM golang:1.22-alpine AS builder
WORKDIR /app

# 1. Сначала копируем файлы модуля
COPY go.mod ./
COPY go.sum* ./

# 2. Копируем исходный код
COPY main.go ./

# 3. Генерируем go.sum и скачиваем зависимости
RUN go mod tidy

# 4. Собираем бинарник
RUN CGO_ENABLED=0 GOOS=linux go build -a -installsuffix cgo -o main .

# Этап 2: Запуск
FROM alpine:latest
RUN apk --no-cache add ca-certificates
WORKDIR /root/
COPY --from=builder /app/main .
EXPOSE 3000
CMD ["./main"]
# Этап 1: Сборка
FROM golang:1.22-alpine AS builder
WORKDIR /app
COPY go.mod ./
# Если go.sum есть, копируем и его (необязательно, но полезно)
COPY go.sum* ./ 
# Эта команда сама подтянет все зависимости и создаст правильный go.sum
RUN go mod tidy 
COPY main.go ./
# Собираем статический бинарный файл
RUN CGO_ENABLED=0 GOOS=linux go build -a -installsuffix cgo -o main .

# Этап 2: Запуск
FROM alpine:latest
RUN apk --no-cache add ca-certificates
WORKDIR /root/
COPY --from=builder /app/main .
EXPOSE 3000
CMD ["./main"]
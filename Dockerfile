FROM golang:1.25.4-alpine3.22 AS builder
RUN apk --no-cache add ca-certificates

WORKDIR /app

COPY go.mod go.sum ./

RUN go mod download -x

COPY main.go .

RUN CGO_ENABLED=0 GOOS=linux go build -o main .

FROM alpine:3.18

WORKDIR /root/
COPY --from=builder /app/main .

EXPOSE 8080

CMD ["./main"]
FROM golang:1.20 AS builder

WORKDIR /app

COPY go.mod ./
COPY go.sum ./
RUN go mod download

COPY cmd/ ./cmd/

RUN go build -o server ./cmd/server

FROM gcr.io/distroless/base

COPY --from=builder /app/server /server

CMD ["/server"]
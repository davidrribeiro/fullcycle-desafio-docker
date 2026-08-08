# --- Build stage ---
FROM golang:1.23-alpine AS builder

WORKDIR /app

COPY go.mod ./
COPY main.go ./

RUN CGO_ENABLED=0 GOOS=linux go build -ldflags="-s -w" -trimpath -o app .

# --- Final stage ---
FROM scratch

COPY --from=builder /app/app /app

ENTRYPOINT ["/app"]

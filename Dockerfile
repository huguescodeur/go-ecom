# STAGE 1 : BUILD

FROM golang:1.27.5-alpine AS builder

WORKDIR /app

COPY go.mod go.sum ./

RUN go mod download

COPY . .

RUN CGO_ENABLED=0 go build \
    -trimpath \
    -ldflags="-s -w" \
    -o server ./cmd


# STAGE 2 : RUNTIME

FROM alpine:3.25.0

WORKDIR /app

RUN apk --no-cache add ca-certificates

RUN addgroup -S app && adduser -S -G app app

COPY --from=builder /app/server ./server

USER app

EXPOSE 7070

CMD ["./server"]
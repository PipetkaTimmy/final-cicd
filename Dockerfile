FROM golang:1.24 AS build
WORKDIR /app
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -trimpath -ldflags="-s -w" -o /out/app ./...

FROM gcr.io/distroless/static-debian12
WORKDIR /app
COPY --from=build /out/app /app/main
COPY tracker.db /app/tracker.db
ENTRYPOINT ["/app/main"]

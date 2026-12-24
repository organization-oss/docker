FROM golang:1.23-alpine AS build
WORKDIR /src
COPY . .
RUN CGO_ENABLED=0 go build -o /out/games-api ./cmd/api

FROM alpine:3.20
RUN adduser -D -u 10001 app
USER app
COPY --from=build /out/games-api /usr/local/bin/games-api
EXPOSE 8080
ENTRYPOINT ["games-api"]

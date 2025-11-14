FROM alpine:latest

RUN apk add --no-cache ffmpeg netcat-openbsd

WORKDIR /app
COPY server.sh /app/server.sh
RUN chmod +x /app/server.sh

ENV PORT=10000

EXPOSE 10000

CMD ["/app/server.sh"]

#!/bin/sh

INPUT_URL="${INPUT_URL:-https://8241.brasilstream.com.br/stream?origem=site}"
PORT="${PORT:-10000}"

echo "Relay iniciado!"
echo "Entrada: $INPUT_URL"
echo "Saída: porta $PORT em /stream.mp3"

while true; do
  {
    echo "HTTP/1.1 200 OK";
    echo "Content-Type: audio/mpeg";
    echo "Connection: close";
    echo;

    ffmpeg -re -i "$INPUT_URL" -vn -acodec libmp3lame -ab 128k -f mp3 - 2>/dev/null
  } | nc -l -p "$PORT" -q 0
done

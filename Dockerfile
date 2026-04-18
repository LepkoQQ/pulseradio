FROM debian:trixie-slim

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
  icecast2 \
  liquidsoap \
  ffmpeg \
  media-types \
  supervisor \
  && rm -rf /var/lib/apt/lists/*

EXPOSE 8000

RUN useradd -m radio
WORKDIR /app
RUN chown radio:radio /app

USER radio

CMD ["supervisord", "-c", "/app/supervisord.conf"]

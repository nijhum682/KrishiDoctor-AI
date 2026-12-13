# Stage 1: Build Flutter Web release
FROM ghcr.io/cirruslabs/flutter:stable AS builder

WORKDIR /app
COPY pubspec.yaml pubspec.lock ./
RUN flutter pub get

COPY . .
RUN flutter build web --release --no-tree-shake-icons

# Stage 2: Serve with Python backend (TTS, AI chat, bdapps webhooks)
FROM python:3.11-slim

WORKDIR /app
COPY --from=builder /app/build/web ./build/web
COPY server.py ./

EXPOSE 5000
CMD ["python", "server.py"]

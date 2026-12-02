#!/bin/sh
# Muc 4.1.3 - chay PostgreSQL. Chay lai nhieu lan khong loi.

docker rm -f pg-tim-kiem >/dev/null 2>&1 || true

docker run -d \
  --name pg-tim-kiem \
  -e POSTGRES_DB=timkiem \
  -e POSTGRES_USER=tk \
  -e POSTGRES_PASSWORD=tk2026 \
  -p 5436:5432 \
  -v pgdata-tk:/var/lib/postgresql/data \
  --restart unless-stopped \
  --memory 256m \
  postgres:16-alpine

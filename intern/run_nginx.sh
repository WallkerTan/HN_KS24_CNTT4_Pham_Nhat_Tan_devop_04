#!/bin/sh
# Muc 4.1.2 - chay trang tinh bang nginx. Chay lai nhieu lan khong loi.

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

docker rm -f web-static >/dev/null 2>&1 || true

docker run -d \
  --name web-static \
  -p 8084:80 \
  -v "$SCRIPT_DIR/site":/usr/share/nginx/html:ro \
  --restart on-failure:3 \
  nginx:1.27-alpine

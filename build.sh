#!/bin/bash
set -euo pipefail

VERSION="$(tr -d '[:space:]' < VERSION)"

docker buildx build --platform linux/amd64,linux/arm64 \
  --build-arg VERSION="${VERSION}" \
  -t brunohenriquy/nobreak-nut:latest \
  -t "brunohenriquy/nobreak-nut:${VERSION}" \
  --push .

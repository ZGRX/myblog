#!/usr/bin/env bash
# Cloudflare 构建用：确保主题子模块和指定版本的 Hugo 存在，然后构建到 public/
set -euo pipefail
HUGO_VERSION="${HUGO_VERSION:-0.172.2}"

git submodule update --init --recursive

if command -v hugo >/dev/null && hugo version | grep -q "v${HUGO_VERSION}"; then
  HUGO=hugo
else
  echo "Downloading Hugo ${HUGO_VERSION}..."
  mkdir -p .bin
  curl -fsSL "https://github.com/gohugoio/hugo/releases/download/v${HUGO_VERSION}/hugo_extended_${HUGO_VERSION}_linux-amd64.tar.gz" | tar -xz -C .bin hugo
  HUGO=./.bin/hugo
fi

"$HUGO" version
"$HUGO" --gc --minify

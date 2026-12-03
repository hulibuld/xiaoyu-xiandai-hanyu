#!/usr/bin/env bash
# 打包 Cloudflare Pages 用的部署目录：dist/
# page.html 复刻成 dist/index.html（Pages 的根路径要 index.html），另两份页面原样复制。
set -euo pipefail
cd "$(dirname "$0")"
rm -rf dist
mkdir -p dist
cp page.html dist/index.html
cp tone-game.html kg-mindmap-viewer.html dist/
echo "dist ready: $(ls dist | tr '\n' ' ')"
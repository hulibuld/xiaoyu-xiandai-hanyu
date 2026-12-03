#!/usr/bin/env bash
cd "$(dirname "$0")"
echo "本地服务已启动：浏览器打开 http://localhost:8000"
python3 -m http.server 8000

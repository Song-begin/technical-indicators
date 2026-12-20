#!/bin/zsh
# 双击本文件：启动本地文档服务并在浏览器打开
cd "$(dirname "$0")"
PORT=8787
if ! curl -s -o /dev/null "http://127.0.0.1:$PORT/"; then
  nohup python3 -m http.server "$PORT" --bind 127.0.0.1 >/dev/null 2>&1 &
  sleep 1
fi
open "http://127.0.0.1:$PORT/"

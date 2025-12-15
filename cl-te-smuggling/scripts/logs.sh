#!/bin/bash

# ログ監視スクリプト
# ProxyとBackendのログをリアルタイムで表示

echo "📊 ログ監視を開始します..."
echo "   Ctrl+C で終了"
echo ""
echo "=========================================="
echo "Proxy (フロント) と Backend のログを同時表示"
echo "=========================================="
echo ""
echo "📺 2つのログを同時表示します（Ctrl+Cで終了）"
echo ""

npx -y concurrently \
  -n "Proxy,Backend" \
  -c "cyan,green" \
  --kill-others \
  "docker logs -f hrs-proxy 2>&1 | grep --line-buffered -E 'PROXY|GET|POST'" \
  "docker logs -f hrs-backend 2>&1 | grep --line-buffered -E 'BACKEND RECEIVED|GET|POST|admin|login|profile'"

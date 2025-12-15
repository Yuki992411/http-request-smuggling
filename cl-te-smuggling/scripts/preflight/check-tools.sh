#!/bin/bash

# ツール確認スクリプト

echo "3️⃣  必要なツールの確認..."

# nc (netcat) の確認
if command -v nc &> /dev/null; then
  echo "   ✅ nc (netcat) 利用可能"
  NC_VERSION=$(nc -h 2>&1 | head -n 1 || echo "unknown")
  echo "      バージョン: $NC_VERSION"
else
  echo "   ❌ nc (netcat) がインストールされていません"
  echo "      macOS: brew install netcat または nmap"
  echo "      Linux: apt install netcat または yum install nmap-ncat"
  exit 1
fi

# curl の確認
if command -v curl &> /dev/null; then
  echo "   ✅ curl 利用可能"
else
  echo "   ❌ curl がインストールされていません"
  exit 1
fi

# npx の確認
if command -v npx &> /dev/null; then
  echo "   ✅ npx 利用可能"
  # concurrently のキャッシュを事前にダウンロード
  npx -y concurrently --version > /dev/null 2>&1
else
  echo "   ❌ npx がインストールされていません"
  exit 1
fi

echo ""

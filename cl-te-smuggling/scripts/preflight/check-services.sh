#!/bin/bash

# サービス確認スクリプト

echo "4️⃣  サービスの確認..."

# ポートの確認
if nc -zv localhost 8080 2>&1 | grep -q succeeded; then
  echo "   ✅ ポート 8080 でリスニング中"
else
  echo "   ⚠️  ポート 8080 が開いていません"
  echo "      コンテナを起動してください: docker compose up -d"
fi

# 接続テスト
HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" http://localhost:8080/ 2>/dev/null || echo "000")
if [ "$HTTP_CODE" = "200" ]; then
  echo "   ✅ HTTP/1.1 エンドポイント正常 (http://localhost:8080/)"
else
  echo "   ⚠️  HTTP/1.1 エンドポイントに接続できません (HTTP $HTTP_CODE)"
fi

echo ""

#!/bin/bash

# プリフライトチェック - デモ実行前の環境確認

set -e

echo "🔍 HTTP Request Smuggling デモ環境のプリフライトチェック"
echo "=========================================="
echo ""

# スクリプトのディレクトリを取得
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PREFLIGHT_DIR="$SCRIPT_DIR/preflight"

# 各チェックスクリプトを実行
bash "$PREFLIGHT_DIR/check-docker.sh"
bash "$PREFLIGHT_DIR/check-tools.sh"
bash "$PREFLIGHT_DIR/check-services.sh"

echo "=========================================="
echo "✅ プリフライトチェック完了"
echo ""
echo "📋 次のステップ:"
echo "   1. コンテナ起動: docker compose up -d"
echo "   2. ログ監視: ./scripts/logs.sh"
echo "   3. 攻撃実行: ./scripts/demo.sh [1|2|3]"

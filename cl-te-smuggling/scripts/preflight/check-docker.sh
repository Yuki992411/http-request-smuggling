#!/bin/bash

# Docker環境確認スクリプト

echo "1️⃣  Docker の確認..."

if command -v docker &> /dev/null; then
  echo "   ✅ Docker インストール済み: $(docker --version)"
else
  echo "   ❌ Docker がインストールされていません"
  echo "      インストール: https://docs.docker.com/get-docker/"
  exit 1
fi

if command -v docker-compose &> /dev/null || docker compose version &> /dev/null; then
  echo "   ✅ Docker Compose 利用可能"
else
  echo "   ❌ Docker Compose が利用できません"
  exit 1
fi

echo ""

# コンテナの状態確認
echo "2️⃣  コンテナの状態確認..."

if docker ps | grep -q hrs-proxy; then
  echo "   ✅ Proxy コンテナ起動中"
else
  echo "   ⚠️  Proxy コンテナが起動していません"
  echo "      起動するには: docker compose up -d"
fi

if docker ps | grep -q hrs-backend; then
  echo "   ✅ Backend コンテナ起動中"
else
  echo "   ⚠️  Backend コンテナが起動していません"
  echo "      起動するには: docker compose up -d"
fi

echo ""

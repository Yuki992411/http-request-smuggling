# トラブルシューティングガイド

HTTP Request Smuggling デモ環境で発生する可能性のある問題と解決方法をまとめています。

## 📋 目次

1. [攻撃が成功しない](#攻撃が成功しない)
2. [Keep-Alive 接続が切断される](#keep-alive-接続が切断される)
3. [デモ録画の方法](#デモ録画の方法)

---

## 攻撃が成功しない

### 症状

- `/admin` ページにアクセスできない
- Backend のログに Smuggled リクエストが表示されない
- 正常なレスポンスしか返ってこない

### 対策

#### 1. Keep-Alive の確認

```bash
curl -v http://localhost:8080/ 2>&1 | grep -i connection
```

`Connection: keep-alive` が表示されることを確認してください。

#### 2. Content-Length の確認

```bash
printf '0\r\n\r\nGET /admin HTTP/1.1\r\nHost: localhost\r\n\r\n' | wc -c
# 期待値: 47
```

#### 3. コンテナの再起動

```bash
docker compose restart
```

---

## Keep-Alive 接続が切断される

### 症状

- 2 つ目のリクエストが Smuggled リクエストにならない
- 毎回新しい TCP 接続が確立される
- `Connection: close` がレスポンスに含まれる

### 原因

1. **Nginx の設定不足**
2. **Backend がエラーで接続を切断**
3. **タイムアウトが短すぎる**

### 対策

#### 1. Nginx の設定確認

`proxy/nginx.conf`:

```nginx
events {}

http {
    server {
        listen 8080;
        location / {
            proxy_pass http://hrs-backend:3000;
            proxy_http_version 1.1;  # ← 必須
            proxy_set_header Connection "";  # ← 必須
        }
    }
}
```

#### 2. Backend のログを確認

```bash
docker logs hrs-backend 2>&1 | grep -i error
```

エラーがあれば、リクエストが正しくパースされていません。

---

## デモ録画の方法

### asciinema を使用したデモ録画

LT やプレゼンテーション用にデモを事前録画できます：

```bash
# インストール
brew install asciinema

# 録画開始
asciinema rec demo-recording.cast

# デモ実行
./scripts/demo.sh

# 録画停止（Ctrl+D）

# 再生
asciinema play demo-recording.cast

# Web にアップロード（オプション）
asciinema upload demo-recording.cast
```

### ターミナルの準備

プレゼンテーション時の推奨設定：

- **フォントサイズ**: iTerm2 で `Cmd + +` を数回押して拡大
- **画面分割**: 上部に Nginx ログ、下部に Backend ログ
- **tmux**: `./scripts/logs.sh` が自動で 2 分割

### 録画のヒント

1. **クリーンな環境で開始**: `docker compose down && docker compose up -d`
2. **ログをクリア**: 録画前にコンテナを再起動
3. **タイミング**: 攻撃実行後、ログが表示されるまで数秒待つ
4. **バックアップ**: 本番前に必ず録画しておく

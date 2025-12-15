# HTTP Request Smuggling デモ環境

このリポジトリは、HTTP Request Smuggling の各種攻撃手法を実証するデモ環境を提供します。

## 📚 利用可能なデモ

### 1. [CL.TE Smuggling](./cl-te-smuggling/)

**Content-Length vs Transfer-Encoding の解釈ズレを利用した攻撃**

- Nginx 1.20（RFC 7230 非準拠）と Node.js バックエンドの構成
- `/admin` への不正アクセスを実演
- HTTP/1.1 Keep-Alive 接続を利用

📖 [CL.TE Smuggling のデモを見る →](./cl-te-smuggling/)

---

### 2. [H2.TE Smuggling](./h2-te-smuggling/) 🚧

**HTTP/2 → HTTP/1.1 ダウングレード時の Response Queue Poisoning**

⚠️ **Coming Soon** - 実装予定

---

## 🚀 クイックスタート

### CL.TE Smuggling を試す

```bash
cd cl-te-smuggling
./scripts/preflight.sh
docker compose up -d
./scripts/demo.sh
```

詳細は各ディレクトリの README.md を参照してください。

---

## 🛡️ 対策方法

### 1. HTTP/2 への完全移行（最も効果的）

HTTP/2 では以下の理由により Request Smuggling が根本的に防止されます：

- **バイナリフレーミング層**: テキストベースのパース不要、リクエスト境界が明確
- **明示的なフレーム長**: 各フレームの長さがヘッダーに含まれる
- **Transfer-Encoding の禁止**: RFC 7540 により HTTP/2 では使用不可

```nginx
server {
    listen 443 ssl http2;

    location / {
        # バックエンドも HTTP/2 を使用
        proxy_pass https://backend;
        proxy_http_version 2.0;
    }
}
```

⚠️ **注意**: HTTP/2 フロントエンド → HTTP/1.1 バックエンドの構成では、プロトコルダウングレード時に H2.TE Smuggling が発生する可能性があります。フロントエンドとバックエンドの両方を HTTP/2 にすることを強く推奨します。

### 2. Transfer-Encoding: chunked を拒否

RFC 7230 では Content-Length と Transfer-Encoding の同時使用を禁止しています。
また、RFC 9113（HTTP/2）では Transfer-Encoding: chunked は互換性がなく、このヘッダーを含むリクエストは不正として扱うことが推奨されています。

```nginx
# Transfer-Encoding: chunked を含むリクエストを拒否
map $http_transfer_encoding $invalid_transfer_encoding {
    default 0;
    "~chunked" 1;
}

server {
    if ($invalid_transfer_encoding) {
        return 400;
    }
}
```

**Nginx 1.21.1 以降では Content-Length と Transfer-Encoding の両方が存在する場合、自動的に拒否されます。**

---

## ⚠️ 免責事項

このデモ環境は**教育目的のみ**に使用してください。
許可なく本番環境やサードパーティのシステムに対して攻撃を実行することは違法です。

---

## 📚 参考資料

- [HTTP Request Smuggling (PortSwigger)](https://portswigger.net/web-security/request-smuggling)
- [RFC 7230 - HTTP/1.1 Message Syntax and Routing](https://tools.ietf.org/html/rfc7230)
- [HTTP Desync Attacks (James Kettle, Black Hat 2019)](https://portswigger.net/research/http-desync-attacks-request-smuggling-reborn)

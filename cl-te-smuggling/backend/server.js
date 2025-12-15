const http = require("http");
const express = require("express");

// ⚠️ 警告: insecureHTTPParser を有効化（デモ用のみ）
// 本番環境では絶対に使用しない
http.globalAgent.insecureHTTPParser = true;

const app = express();

// リクエストのタイムスタンプ付きロギング
app.use((req, res, next) => {
  const timestamp = new Date().toISOString();
  console.log(`[${timestamp}] ==== BACKEND RECEIVED ====`);
  console.log(`[${timestamp}] ${req.method} ${req.url}`);
  console.log(`[${timestamp}] Headers:`, {
    host: req.headers.host,
    "content-length": req.headers["content-length"],
    "transfer-encoding": req.headers["transfer-encoding"],
    connection: req.headers.connection,
    "x-forwarded-for": req.headers["x-forwarded-for"],
  });
  console.log(`[${timestamp}] Protocol: ${req.httpVersion}`);
  next();
});

// ルート
app.get("/", (req, res) => {
  res.send("Backend: OK\n");
});

// 管理者ページ（攻撃ターゲット）
app.get("/admin", (req, res) => {
  res.send("🔥 ADMIN PAGE - UNAUTHORIZED ACCESS 🔥\n");
});

// ログインエンドポイント（ポイズニング用）
app.post("/login", (req, res) => {
  console.log(`[${new Date().toISOString()}] Login attempt detected`);
  res.send("Login processed\n");
});

// プロフィールページ（被害者リクエスト用）
app.get("/profile", (req, res) => {
  const cookie = req.headers.cookie || "none";
  res.send(`Profile page - Cookie: ${cookie}\n`);
});

// 404ハンドラー
app.use((req, res) => {
  console.log(
    `[${new Date().toISOString()}] 404 Not Found: ${req.method} ${req.url}`
  );
  res.status(404).send("Not Found\n");
});

const PORT = 3000;
const server = http.createServer(
  {
    insecureHTTPParser: true, // デモ用：厳格なHTTPパースを無効化
  },
  app
);

server.listen(PORT, () => {
  console.log(
    `[${new Date().toISOString()}] Backend listening on port ${PORT}`
  );
  console.log(
    `[${new Date().toISOString()}] ⚠️  WARNING: insecureHTTPParser enabled (vulnerable to HTTP Request Smuggling)`
  );
  console.log(
    `[${new Date().toISOString()}] HTTP/1.1 with Transfer-Encoding: chunked support enabled`
  );
});

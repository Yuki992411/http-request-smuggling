FROM nginx:1.20-alpine

# Nginx設定ファイルをコピー
COPY nginx.conf /etc/nginx/nginx.conf

EXPOSE 8080

CMD ["nginx", "-g", "daemon off;"]

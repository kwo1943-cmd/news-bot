# ====== 新聞日報自動化系統 ======
# Railway 雲端部署用 Dockerfile
# 基於 n8n 官方映像，加入工作流模板

FROM n8nio/n8n:latest

# 設定時區（香港）
ENV TZ=Asia/Hong_Kong

# 複製 n8n 工作流 JSON 模板到容器內
COPY n8n/news-daily-workflow.json /home/node/workflows/

# n8n 預設環境變數（可在 Railway Dashboard 覆蓋）
ENV N8N_PORT=5678
ENV N8N_PROTOCOL=https
ENV DB_TYPE=sqlite
ENV N8N_USER_MANAGEMENT_DISABLED=true
ENV N8N_BASIC_AUTH_ACTIVE=true
ENV N8N_BASIC_AUTH_USER=admin

# 健康檢查
HEALTHCHECK --interval=30s --timeout=10s --start-period=30s --retries=3 \
  CMD wget -qO- http://localhost:5678/healthz || exit 1

# n8n 預設監聽埠
EXPOSE 5678

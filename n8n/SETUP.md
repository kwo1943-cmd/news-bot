# 新聞收集系統 - 環境搭建指南

## 🎯 架構總覽

```
[RSS來源 x10] → [n8n 定時抓取] → [AI篩選(Gemini)] → [Telegram推送]
```

---

## 📦 第一步：部署 n8n (二選一)

### 方案 A：Railway 雲端部署（✅ 推薦，24/7 運行）

1. 到 https://railway.app 用 GitHub 帳號註冊
2. 點擊 **New Project** → **Deploy from GitHub Repo**
3. 選擇含有 `docker-compose.yml` 的專案
4. 在 Railway Dashboard → Variables 中設定以下環境變數：
   - `N8N_ENCRYPTION_KEY`（隨機32字元）
   - `GEMINI_API_KEY`
5. 點擊 Deploy，等待 2-3 分鐘
6. 取得你的 n8n 網址：`https://你的專案名.up.railway.app`

### 方案 B：本地測試（開發用）

```powershell
# 直接執行 n8n（會自動下載）
npx n8n start

# 打開瀏覽器訪問 http://localhost:5678
```

> ⚠️ 本地模式需要電腦 24 小時開機，僅建議測試用。

---

## 🔑 第二步：申請 Gemini API Key（免費）

1. 前往 https://aistudio.google.com/apikey
2. 登入 Google 帳號
3. 點擊 **Create API Key**
4. 複製金鑰，貼入 `.env` 中的 `GEMINI_API_KEY`

> Gemini Flash 每日免費額度：1,500 次請求，日報只需 1 次，完全免費。

---

## 🤖 第三步：建立 Telegram Bot

1. 在 Telegram 搜尋 `@BotFather`
2. 發送 `/newbot`，依指示設定名稱
3. 取得 **Bot Token**，貼入 `.env`
4. 搜尋你的 Bot 並發送 `/start`
5. 在瀏覽器輸入以下網址取得 Chat ID：
   ```
   https://api.telegram.org/bot<你的Token>/getUpdates
   ```
6. 將回傳的 `chat.id` 貼入 `.env` 中的 `TELEGRAM_CHAT_ID`

---

## 📋 下一步

環境搭建完成後，繼續：
- 第二階段：配置 10 大 RSS 數據源
- 第三階段：匯入 n8n 工作流模板
- 第四階段：測試並上線

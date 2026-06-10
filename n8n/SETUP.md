# 🗞️ 新聞收集系統 - Railway 雲端部署指南

## 🎯 系統架構

```
[RSS來源 x20 (10大類別)] → [n8n 定時抓取 07:30] → [MiniMax-M3 AI 篩選摘要] → [Telegram 推播]
```

---

## 🚀 Railway 部署步驟（約 5 分鐘）

### ⚠️ 先設定環境變數再部署！

進入 Railway Dashboard → 你的 `news-bot` 專案 → **Variables** 分頁，添加以下變數：

| 變數名稱 | 值 | 說明 |
|---------|---|------|
| `N8N_ENCRYPTION_KEY` | `newsdaily2026encryptionkey123` | n8n 資料加密金鑰 |
| `N8N_HOST` | （Railway 自動產生網址） | 部署後 Railway 給的網址 |
| `N8N_PROTOCOL` | `https` | **必須設為 https** |
| `N8N_BASIC_AUTH_PASSWORD` | `newsdaily2026` | n8n 登入密碼 |
| `MINIMAX_API_KEY` | `sk-api-anBSpU0G9z0YOqMre3ao75GMyNaInG1ZxxH_D-vBICofXjdi502BtvQON1057rWwO71DNieUZQaGGfmdDUBDHlOVy7zLYHtbZ3Rqh4elWDFULY0BcLHvxzs` | MiniMax API 金鑰 |
| `TELEGRAM_BOT_TOKEN` | `8953134828:AAFrKEqTi2pSVQ_FxxPqk5DfINxVIi6kb3o` | Telegram Bot Token |
| `TELEGRAM_CHAT_ID` | `6215937428` | Telegram Chat ID |

### 第一步：GitHub 自動部署

Railway 會在偵測到 push 後自動部署。建置約 3-5 分鐘。

### 第二步：登入 n8n

部署成功後，Railway 提供公開網址（如 `news-bot-production.up.railway.app`）：

```
https://你的網址.up.railway.app
```

登入帳密：
- 用戶名：`admin`
- 密碼：`newsdaily2026`

### 第三步：匯入工作流

1. n8n 右上角 **Settings** → **Import**
2. 上傳本機的 `n8n/news-daily-workflow.json`
3. 看到 25 個節點的工作流
4. 點擊右上角 **Activate** 啟動排程

### 第四步：手動測試

點擊 **Execute Workflow** 手動執行，檢查 Telegram 收到日報。

> ⚠️ Telegram Bot：先在 Telegram 搜尋你的 Bot 並發送 `/start`，否則 Bot 無法主動傳訊息給你。

---

## 📡 10 大 RSS 類別（共 20 個來源）

| 類別 | RSS 來源 |
|------|---------|
| 🤖 AI/科技 | The Verge, MIT Technology Review |
| 🎮 遊戲 | IGN, Polygon |
| 🏀 NBA | ESPN NBA, Bleacher Report |
| 🇭🇰 香港 | 明報, 香港01 |
| 🌍 國際 | BBC News, Reuters |
| 🖨️ 3D打印 | All3DP, 3DPrint.com |
| ✈️ 旅遊 | Lonely Planet, Travel + Leisure |
| 🍜 內地飲食 | 大眾點評, 美食天下 |
| 😄 趣聞 | Reddit r/interesting, Bored Panda |
| 🧸 玩具 | The Toy Insider, Toy News |

---

## 🔧 本地測試（可選）

```powershell
docker compose -f n8n/docker-compose.yml up -d
# 打開 http://localhost:5678
```

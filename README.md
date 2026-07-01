# InBody 紀錄

個人 InBody 身體組成報告追蹤網頁。前端是靜態網頁（GitHub Pages 發布），
資料存在 **Cloudflare Worker + KV**，不放在這個 repo 裡，用密碼保護讀寫，
不會被公開看到。

線上網址：`https://reika1127.github.io/inbody-tracker/`

## 架構

```
瀏覽器（index.html / add.html）
   │  帶著密碼（X-Auth-Password）
   ▼
Cloudflare Worker（worker/worker.js，驗證密碼）
   │
   ▼
Cloudflare KV（真正存資料的地方）
```

`data.json` 只是最初兩筆歷史紀錄的備份，不是網頁實際讀取的來源。

## 部署 Cloudflare Worker（第一次設定，全部在網頁後台點選，不用裝任何東西）

1. 到 [dash.cloudflare.com](https://dash.cloudflare.com) 註冊 / 登入（免費方案）
2. **Workers & Pages → Create → Create Worker**，取名例如 `inbody-api` → Deploy 一次
3. 進入這個 Worker → **Edit code**，把 `worker/worker.js` 的內容整個貼上覆蓋 → **Deploy**
4. **Workers & Pages → KV → Create namespace**，取名 `INBODY_KV`
5. 回到 Worker → **Settings → Variables → KV Namespace Bindings** → Add binding：
   Variable name 填 `INBODY_KV`，選剛剛建立的 namespace
6. 同一頁 **Environment Variables** → Add variable：名稱 `AUTH_PASSWORD`，勾選 **Encrypt**，
   填一個你自己的密碼（這組密碼就是網頁的登入密碼）
7. （建議）再加一個變數 `ALLOWED_ORIGIN`，值填 `https://reika1127.github.io`，
   限制只有你的網站能呼叫這支 API
8. 存檔後會拿到一個網址，例如 `https://inbody-api.你的子網域.workers.dev`

拿到網址後，把 `index.html` 和 `add.html` 裡的：
```js
const API_BASE = 'https://REPLACE-ME.workers.dev';
```
改成你自己的網址（兩個檔案都要改），存檔、commit、push。

## 匯入歷史資料

`seed.sh` 裡有原本兩筆歷史紀錄（2023/10/05、2023/12/01）。
把腳本裡的 `API_BASE` 和 `PASSWORD` 改成你自己的，在終端機執行：

```bash
bash seed.sh
```

## 如何新增一筆新的測量紀錄

打開 `add.html`，輸入密碼登入，填表單（數字直接照抄 InBody 報告），按送出即可，
會直接寫進 Cloudflare KV，網頁馬上就能看到新的一筆。

## 技術說明

- 前端：純 HTML + CSS + 原生 JavaScript，圖表用 [Chart.js](https://www.chartjs.org/)（CDN 載入）
- 後端：Cloudflare Worker（`worker/worker.js`），資料存在 Cloudflare KV
- 密碼只存在瀏覽器的 sessionStorage（或勾選記住裝置後存 localStorage），不會出現在程式碼或 GitHub repo 裡
- GitHub repo 本身可以維持 public，因為裡面不含任何個人健康資料

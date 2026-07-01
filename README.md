# InBody 紀錄

個人 InBody 身體組成報告追蹤網頁，純靜態，資料存在 `data.json`，由 GitHub Pages 直接發布。

線上網址（開啟 GitHub Pages 後）：
`https://reika1127.github.io/inbody-tracker/`

## 內容

- 本次摘要：體重 / 骨骼肌量 / 體脂肪率 / InBody 評分 / 內臟脂肪等級，並顯示與上一筆紀錄的差異
- 整體趨勢折線圖：體重 / 體脂肪率 / 骨骼肌量
- 部位別比較（左右手臂、軀幹、左右腿）：肌肉量 / 體脂肪量，左右對稱長條圖，可切換任一次的紀錄查看
- 部位別歷史趨勢：五個部位的肌肉量或體脂肪量隨時間變化的多線圖

## 如何新增一筆新的測量紀錄

打開 `data.json`，在 `records` 陣列最後面新增一個物件（記得前一個物件結尾要補上逗號），格式如下，數字直接照抄 InBody 報告即可：

```json
{
  "date": "2024-02-01",
  "weight": 56.5,
  "smm": 24.8,
  "bodyFatMass": 12.5,
  "pbf": 22.1,
  "bmi": 20.7,
  "inbodyScore": 82,
  "bmr": 1320,
  "whr": 0.80,
  "visceralFat": 4,
  "targetWeight": 57.0,
  "weightControl": 0.5,
  "fatControl": 0.0,
  "muscleControl": 0.5,
  "segments": {
    "lean": { "leftArm": 2.2, "rightArm": 2.2, "trunk": 19.5, "leftLeg": 7.2, "rightLeg": 7.3 },
    "leanPercent": { "leftArm": 101.0, "rightArm": 100.5, "trunk": 102.0, "leftLeg": 108.0, "rightLeg": 109.0 },
    "fat": { "leftArm": 0.7, "rightArm": 0.7, "trunk": 5.8, "leftLeg": 2.0, "rightLeg": 2.0 },
    "fatPercent": { "leftArm": 80.0, "rightArm": 79.0, "trunk": 110.0, "leftLeg": 85.0, "rightLeg": 85.0 }
  },
  "circumference": {
    "neck": 32.0, "chest": 85.0, "abdomen": 73.0, "hip": 90.0,
    "rightArm": 28.0, "leftArm": 27.8, "rightThigh": 50.0, "leftThigh": 49.8
  }
}
```

`records` 必須按日期由舊到新排序，網頁才會正確畫出趨勢圖。

存檔後 commit + push，GitHub Pages 會在約 1 分鐘內自動更新。也可以直接把新的 InBody 報告截圖傳給 Claude，請它幫忙讀取數字、更新 `data.json` 並 push。

## 技術說明

- 純 HTML + CSS + 原生 JavaScript，圖表使用 [Chart.js](https://www.chartjs.org/)（透過 CDN 載入，不需要建置流程）
- 沒有後端、沒有資料庫，所有資料就是 `data.json` 這個檔案
- 可以直接用瀏覽器打開 `index.html` 在本機預覽，或透過 GitHub Pages 上線

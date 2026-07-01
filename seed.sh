#!/bin/bash
# 部署好 Cloudflare Worker 之後，在你自己的電腦上執行這支腳本，
# 把 data.json 裡原本的兩筆歷史紀錄匯入新的 Worker + KV 後端。
#
# 用法：
#   1. 把下面兩個變數改成你自己的
#   2. bash seed.sh

API_BASE="https://REPLACE-ME.workers.dev"
PASSWORD="你的AUTH_PASSWORD"

curl -s -X POST "$API_BASE/records" \
  -H "Content-Type: application/json" \
  -H "X-Auth-Password: $PASSWORD" \
  -d '{
    "profile": { "name": "葛湘羚", "height": 165, "gender": "女" },
    "record": {
      "date": "2023-10-05",
      "weight": 58.6, "smm": 23.6, "bodyFatMass": 15.1, "pbf": 25.8,
      "bmi": 21.5, "inbodyScore": 77, "bmr": 1309, "whr": 0.77, "visceralFat": 5,
      "targetWeight": 57.1, "weightControl": -1.5, "fatControl": -2.0, "muscleControl": 0.5,
      "segments": {
        "lean": { "leftArm": 1.9, "rightArm": 1.9, "trunk": 17.9, "leftLeg": 7.4, "rightLeg": 7.6 },
        "fat": { "leftArm": 1.0, "rightArm": 0.9, "trunk": 6.8, "leftLeg": 2.7, "rightLeg": 2.8 }
      },
      "circumference": { "neck": 30.5, "chest": 83.2, "abdomen": 72, "hip": 93.5, "rightArm": 27.5, "leftArm": 27.3, "rightThigh": 52.3, "leftThigh": 52.3 }
    }
  }'
echo ""

curl -s -X POST "$API_BASE/records" \
  -H "Content-Type: application/json" \
  -H "X-Auth-Password: $PASSWORD" \
  -d '{
    "record": {
      "date": "2023-12-01",
      "weight": 57.0, "smm": 24.2, "bodyFatMass": 13.2, "pbf": 23.1,
      "bmi": 20.9, "inbodyScore": 80, "bmr": 1317, "whr": 0.82, "visceralFat": 5,
      "targetWeight": 57.2, "weightControl": 0.2, "fatControl": 0.0, "muscleControl": 0.2,
      "segments": {
        "lean": { "leftArm": 2.1, "rightArm": 2.1, "trunk": 19.1, "leftLeg": 7.0, "rightLeg": 7.1 },
        "fat": { "leftArm": 0.8, "rightArm": 0.8, "trunk": 6.2, "leftLeg": 2.2, "rightLeg": 2.2 }
      },
      "circumference": { "neck": 32.6, "chest": 86.4, "abdomen": 75.2, "hip": 91.3, "rightArm": 27.9, "leftArm": 27.6, "rightThigh": 49.5, "leftThigh": 49.3 }
    }
  }'
echo ""
echo "完成，回到 add.html 或 index.html 重新整理確認資料。"

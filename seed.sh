#!/bin/bash
# 在自己的電腦上執行，把所有歷史 InBody 紀錄匯入 Cloudflare Worker + KV
# 用法：改好下面兩個變數後執行 bash seed.sh

API_BASE="https://inbody-api.reika-gxl.workers.dev"
PASSWORD="你的AUTH_PASSWORD"

echo "匯入 2023-10-05..."
curl -s -X POST "$API_BASE/records" \
  -H "Content-Type: application/json" \
  -H "X-Auth-Password: $PASSWORD" \
  -d '{"profile": {"name": "葛湘羚", "height": 165, "gender": "女"}, "record": {"date": "2023-10-05", "weight": 58.6, "smm": 23.6, "bodyFatMass": 15.1, "pbf": 25.8, "bmi": 21.5, "inbodyScore": 77, "bmr": 1309, "whr": 0.77, "visceralFat": 5, "targetWeight": 57.1, "weightControl": -1.5, "fatControl": -2.0, "muscleControl": 0.5, "segments": {"lean": {"leftArm": 1.9, "rightArm": 1.9, "trunk": 17.9, "leftLeg": 7.4, "rightLeg": 7.6}, "fat": {"leftArm": 1.0, "rightArm": 0.9, "trunk": 6.8, "leftLeg": 2.7, "rightLeg": 2.8}}, "circumference": {"neck": 30.5, "chest": 83.2, "abdomen": 72, "hip": 93.5, "rightArm": 27.5, "leftArm": 27.3, "rightThigh": 52.3, "leftThigh": 52.3}}}'
echo ""

echo "匯入 2023-12-01..."
curl -s -X POST "$API_BASE/records" \
  -H "Content-Type: application/json" \
  -H "X-Auth-Password: $PASSWORD" \
  -d '{"record": {"date": "2023-12-01", "weight": 57.0, "smm": 24.2, "bodyFatMass": 13.2, "pbf": 23.1, "bmi": 20.9, "inbodyScore": 80, "bmr": 1317, "whr": 0.82, "visceralFat": 5, "targetWeight": 57.2, "weightControl": 0.2, "fatControl": 0.0, "muscleControl": 0.2, "segments": {"lean": {"leftArm": 2.1, "rightArm": 2.1, "trunk": 19.1, "leftLeg": 7.0, "rightLeg": 7.1}, "fat": {"leftArm": 0.8, "rightArm": 0.8, "trunk": 6.2, "leftLeg": 2.2, "rightLeg": 2.2}}, "circumference": {"neck": 32.6, "chest": 86.4, "abdomen": 75.2, "hip": 91.3, "rightArm": 27.9, "leftArm": 27.6, "rightThigh": 49.5, "leftThigh": 49.3}}}'
echo ""

echo "匯入 2024-01-13..."
curl -s -X POST "$API_BASE/records" \
  -H "Content-Type: application/json" \
  -H "X-Auth-Password: $PASSWORD" \
  -d '{"record": {"date": "2024-01-13", "weight": 58.1, "smm": 24.2, "bodyFatMass": 14.0, "pbf": 24.1, "bmi": 21.3, "inbodyScore": 79, "bmr": 1322, "whr": 0.82, "visceralFat": 5, "targetWeight": 57.2, "weightControl": -0.9, "fatControl": -0.9, "muscleControl": 0.0, "segments": {"lean": {"leftArm": 2.1, "rightArm": 2.0, "trunk": 19.0, "leftLeg": 7.1, "rightLeg": 7.2}, "fat": {"leftArm": 0.9, "rightArm": 0.9, "trunk": 6.6, "leftLeg": 2.3, "rightLeg": 2.3}}, "circumference": {"neck": 32.5, "chest": 86.5, "abdomen": 75.4, "hip": 92, "rightArm": 28, "leftArm": 27.8, "rightThigh": 50.1, "leftThigh": 49.9}}}'
echo ""

echo "匯入 2024-02-17..."
curl -s -X POST "$API_BASE/records" \
  -H "Content-Type: application/json" \
  -H "X-Auth-Password: $PASSWORD" \
  -d '{"record": {"date": "2024-02-17", "weight": 57.8, "smm": 24.5, "bodyFatMass": 13.4, "pbf": 23.2, "bmi": 21.2, "inbodyScore": 80, "bmr": 1328, "whr": 0.82, "visceralFat": 5, "targetWeight": 57.6, "weightControl": -0.2, "fatControl": -0.2, "muscleControl": 0.0, "segments": {"lean": {"leftArm": 2.2, "rightArm": 2.1, "trunk": 19.4, "leftLeg": 7.2, "rightLeg": 7.3}, "fat": {"leftArm": 0.8, "rightArm": 0.8, "trunk": 6.3, "leftLeg": 2.3, "rightLeg": 2.3}}, "circumference": {"neck": 33.2, "chest": 86.9, "abdomen": 74.9, "hip": 91.8, "rightArm": 28.2, "leftArm": 28.5, "rightThigh": 49.9, "leftThigh": 49.8}}}'
echo ""

echo "匯入 2024-03-29..."
curl -s -X POST "$API_BASE/records" \
  -H "Content-Type: application/json" \
  -H "X-Auth-Password: $PASSWORD" \
  -d '{"record": {"date": "2024-03-29", "weight": 58.1, "smm": 24.4, "bodyFatMass": 13.7, "pbf": 23.6, "bmi": 21.3, "inbodyScore": 80, "bmr": 1328, "whr": 0.81, "visceralFat": 5, "targetWeight": 57.6, "weightControl": -0.5, "fatControl": -0.5, "muscleControl": 0.0, "segments": {"lean": {"leftArm": 2.1, "rightArm": 2.1, "trunk": 19.1, "leftLeg": 7.2, "rightLeg": 7.3}, "fat": {"leftArm": 0.8, "rightArm": 0.8, "trunk": 6.4, "leftLeg": 2.3, "rightLeg": 2.3}}, "circumference": {"neck": 32.6, "chest": 86.4, "abdomen": 74.8, "hip": 92.1, "rightArm": 28.1, "leftArm": 27.8, "rightThigh": 50.3, "leftThigh": 50.1}}}'
echo ""

echo "匯入 2024-04-28..."
curl -s -X POST "$API_BASE/records" \
  -H "Content-Type: application/json" \
  -H "X-Auth-Password: $PASSWORD" \
  -d '{"record": {"date": "2024-04-28", "weight": 55.5, "smm": 23.6, "bodyFatMass": 12.6, "pbf": 22.7, "bmi": 20.4, "inbodyScore": 78, "bmr": 1297, "whr": 0.81, "visceralFat": 4, "targetWeight": 57.2, "weightControl": 1.7, "fatControl": 0.6, "muscleControl": 1.1, "segments": {"lean": {"leftArm": 2.0, "rightArm": 2.0, "trunk": 18.5, "leftLeg": 7.0, "rightLeg": 7.1}, "fat": {"leftArm": 0.8, "rightArm": 0.8, "trunk": 5.7, "leftLeg": 2.2, "rightLeg": 2.2}}, "circumference": {"neck": 32, "chest": 84.6, "abdomen": 73, "hip": 90.6, "rightArm": 27.2, "leftArm": 27.1, "rightThigh": 49.4, "leftThigh": 49.2}}}'
echo ""

echo "匯入 2024-05-25..."
curl -s -X POST "$API_BASE/records" \
  -H "Content-Type: application/json" \
  -H "X-Auth-Password: $PASSWORD" \
  -d '{"record": {"date": "2024-05-25", "weight": 57.1, "smm": 24.5, "bodyFatMass": 12.4, "pbf": 21.7, "bmi": 21.0, "inbodyScore": 81, "bmr": 1335, "whr": 0.8, "visceralFat": 4, "targetWeight": 57.2, "weightControl": 0.1, "fatControl": 0.1, "muscleControl": 0.0, "segments": {"lean": {"leftArm": 2.1, "rightArm": 2.1, "trunk": 19.2, "leftLeg": 7.3, "rightLeg": 7.3}, "fat": {"leftArm": 0.7, "rightArm": 0.7, "trunk": 5.7, "leftLeg": 2.1, "rightLeg": 2.1}}, "circumference": {"neck": 32.5, "chest": 85.9, "abdomen": 73.3, "hip": 91.4, "rightArm": 27.7, "leftArm": 27.5, "rightThigh": 49.7, "leftThigh": 49.4}}}'
echo ""

echo "匯入 2024-08-01..."
curl -s -X POST "$API_BASE/records" \
  -H "Content-Type: application/json" \
  -H "X-Auth-Password: $PASSWORD" \
  -d '{"record": {"date": "2024-08-01", "weight": 58.7, "smm": 25.1, "bodyFatMass": 13.2, "pbf": 22.4, "bmi": 21.6, "inbodyScore": 82, "bmr": 1354, "whr": 0.81, "visceralFat": 5, "targetWeight": 58.7, "weightControl": 0.0, "fatControl": 0.0, "muscleControl": 0.0, "segments": {"lean": {"leftArm": 2.2, "rightArm": 2.2, "trunk": 19.6, "leftLeg": 7.3, "rightLeg": 7.5}, "fat": {"leftArm": 0.8, "rightArm": 0.8, "trunk": 6.2, "leftLeg": 2.2, "rightLeg": 2.2}}, "circumference": {"neck": 32.6, "chest": 87, "abdomen": 74.6, "hip": 92.5, "rightArm": 28.1, "leftArm": 28, "rightThigh": 50.4, "leftThigh": 50.4}}}'
echo ""

echo "匯入 2024-09-11..."
curl -s -X POST "$API_BASE/records" \
  -H "Content-Type: application/json" \
  -H "X-Auth-Password: $PASSWORD" \
  -d '{"record": {"date": "2024-09-11", "weight": 57.8, "smm": 24.5, "bodyFatMass": 13.3, "pbf": 23.0, "bmi": 21.2, "inbodyScore": 80, "bmr": 1331, "whr": 0.8, "visceralFat": 4, "targetWeight": 57.8, "weightControl": 0.0, "fatControl": 0.0, "muscleControl": 0.0, "segments": {"lean": {"leftArm": 2.1, "rightArm": 2.1, "trunk": 19.1, "leftLeg": 7.2, "rightLeg": 7.3}, "fat": {"leftArm": 0.8, "rightArm": 0.8, "trunk": 6.2, "leftLeg": 2.3, "rightLeg": 2.3}}, "circumference": {"neck": 32.3, "chest": 86.1, "abdomen": 74, "hip": 92.2, "rightArm": 27.9, "leftArm": 27.9, "rightThigh": 50.6, "leftThigh": 50.3}}}'
echo ""

echo "匯入 2024-10-05..."
curl -s -X POST "$API_BASE/records" \
  -H "Content-Type: application/json" \
  -H "X-Auth-Password: $PASSWORD" \
  -d '{"record": {"date": "2024-10-05", "weight": 57.3, "smm": 24.3, "bodyFatMass": 13.1, "pbf": 22.9, "bmi": 21.0, "inbodyScore": 80, "bmr": 1325, "whr": 0.79, "visceralFat": 4, "targetWeight": 57.3, "weightControl": 0.0, "fatControl": 0.0, "muscleControl": 0.0, "segments": {"lean": {"leftArm": 2.0, "rightArm": 2.0, "trunk": 18.8, "leftLeg": 7.4, "rightLeg": 7.5}, "fat": {"leftArm": 0.8, "rightArm": 0.8, "trunk": 5.9, "leftLeg": 2.3, "rightLeg": 2.3}}, "circumference": {"neck": 32.1, "chest": 84.8, "abdomen": 72.4, "hip": 92.1, "rightArm": 27.7, "leftArm": 27.5, "rightThigh": 50.8, "leftThigh": 50.6}}}'
echo ""

echo "匯入 2024-10-29..."
curl -s -X POST "$API_BASE/records" \
  -H "Content-Type: application/json" \
  -H "X-Auth-Password: $PASSWORD" \
  -d '{"record": {"date": "2024-10-29", "weight": 57.6, "smm": 24.5, "bodyFatMass": 13.2, "pbf": 22.9, "bmi": 21.2, "inbodyScore": 80, "bmr": 1330, "whr": 0.8, "visceralFat": 4, "targetWeight": 57.6, "weightControl": 0.0, "fatControl": 0.0, "muscleControl": 0.0, "segments": {"lean": {"leftArm": 2.1, "rightArm": 2.1, "trunk": 19.1, "leftLeg": 7.2, "rightLeg": 7.4}, "fat": {"leftArm": 0.8, "rightArm": 0.8, "trunk": 6.1, "leftLeg": 2.2, "rightLeg": 2.3}}, "circumference": {"neck": 32.5, "chest": 86.1, "abdomen": 74, "hip": 91.9, "rightArm": 28, "leftArm": 27.8, "rightThigh": 50.3, "leftThigh": 50}}}'
echo ""

echo "匯入 2024-11-29..."
curl -s -X POST "$API_BASE/records" \
  -H "Content-Type: application/json" \
  -H "X-Auth-Password: $PASSWORD" \
  -d '{"record": {"date": "2024-11-29", "weight": 57.4, "smm": 24.0, "bodyFatMass": 13.8, "pbf": 24.0, "bmi": 21.1, "inbodyScore": 79, "bmr": 1312, "whr": 0.82, "visceralFat": 5, "targetWeight": 57.2, "weightControl": -0.2, "fatControl": -0.6, "muscleControl": 0.4, "segments": {"lean": {"leftArm": 2.1, "rightArm": 2.0, "trunk": 19.0, "leftLeg": 7.1, "rightLeg": 7.1}, "fat": {"leftArm": 0.8, "rightArm": 0.8, "trunk": 6.5, "leftLeg": 2.3, "rightLeg": 2.3}}, "circumference": {"neck": 32.6, "chest": 86.4, "abdomen": 75.1, "hip": 91.8, "rightArm": 28.1, "leftArm": 28, "rightThigh": 50.1, "leftThigh": 49.9}}}'
echo ""

echo "全部匯入完成，重新整理網頁確認。"

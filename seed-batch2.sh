#!/bin/bash
# 匯入 2025/01 ~ 2026/07 這批新的 InBody 紀錄
API_BASE="https://inbody-api.reika-gxl.workers.dev"
PASSWORD="你的AUTH_PASSWORD"

echo "匯入 2025-01-04..."
curl -s -X POST "$API_BASE/records" \
  -H "Content-Type: application/json" \
  -H "X-Auth-Password: $PASSWORD" \
  -d '{"record": {"date": "2025-01-04", "weight": 56.7, "smm": 24.2, "bodyFatMass": 12.4, "pbf": 21.9, "bmi": 20.8, "inbodyScore": 80, "bmr": 1326, "whr": 0.8, "visceralFat": 4, "targetWeight": 57.2, "weightControl": 0.5, "fatControl": 0.5, "muscleControl": 0.0, "segments": {"lean": {"leftArm": 2.1, "rightArm": 2.1, "trunk": 18.9, "leftLeg": 7.2, "rightLeg": 7.3}, "fat": {"leftArm": 0.8, "rightArm": 0.7, "trunk": 5.7, "leftLeg": 2.1, "rightLeg": 2.1}}, "circumference": {"neck": 32, "chest": 85.3, "abdomen": 73.1, "hip": 91.2, "rightArm": 27.4, "leftArm": 27.2, "rightThigh": 49.6, "leftThigh": 49.4}}}'
echo ""

echo "匯入 2025-02-04..."
curl -s -X POST "$API_BASE/records" \
  -H "Content-Type: application/json" \
  -H "X-Auth-Password: $PASSWORD" \
  -d '{"record": {"date": "2025-02-04", "weight": 55.7, "smm": 23.2, "bodyFatMass": 13.3, "pbf": 24.0, "bmi": 20.5, "inbodyScore": 78, "bmr": 1285, "whr": 0.81, "visceralFat": 5, "targetWeight": 57.2, "weightControl": 1.5, "fatControl": -0.2, "muscleControl": 1.7, "segments": {"lean": {"leftArm": 2.0, "rightArm": 2.0, "trunk": 18.5, "leftLeg": 6.9, "rightLeg": 7.1}, "fat": {"leftArm": 0.8, "rightArm": 0.8, "trunk": 6.2, "leftLeg": 2.3, "rightLeg": 2.3}}, "circumference": {"neck": 32.2, "chest": 84.9, "abdomen": 73.8, "hip": 90.7, "rightArm": 27.5, "leftArm": 27.5, "rightThigh": 49.3, "leftThigh": 49.3}}}'
echo ""

echo "匯入 2025-03-05..."
curl -s -X POST "$API_BASE/records" \
  -H "Content-Type: application/json" \
  -H "X-Auth-Password: $PASSWORD" \
  -d '{"record": {"date": "2025-03-05", "weight": 57.3, "smm": 23.8, "bodyFatMass": 13.8, "pbf": 24.1, "bmi": 21.0, "inbodyScore": 79, "bmr": 1310, "whr": 0.79, "visceralFat": 5, "targetWeight": 57.1, "weightControl": -0.2, "fatControl": -0.7, "muscleControl": 0.5, "segments": {"lean": {"leftArm": 2.0, "rightArm": 2.0, "trunk": 18.5, "leftLeg": 7.2, "rightLeg": 7.3}, "fat": {"leftArm": 0.8, "rightArm": 0.8, "trunk": 6.3, "leftLeg": 2.4, "rightLeg": 2.4}}, "circumference": {"neck": 31.8, "chest": 84.8, "abdomen": 73.2, "hip": 92.1, "rightArm": 27.6, "leftArm": 27.5, "rightThigh": 50.7, "leftThigh": 50.5}}}'
echo ""

echo "匯入 2025-04-09..."
curl -s -X POST "$API_BASE/records" \
  -H "Content-Type: application/json" \
  -H "X-Auth-Password: $PASSWORD" \
  -d '{"record": {"date": "2025-04-09", "weight": 57.6, "smm": 24.2, "bodyFatMass": 13.2, "pbf": 23.0, "bmi": 21.2, "inbodyScore": 80, "bmr": 1328, "whr": 0.78, "visceralFat": 5, "targetWeight": 57.6, "weightControl": 0.0, "fatControl": 0.0, "muscleControl": 0.0, "segments": {"lean": {"leftArm": 2.0, "rightArm": 2.0, "trunk": 18.6, "leftLeg": 7.3, "rightLeg": 7.5}, "fat": {"leftArm": 0.8, "rightArm": 0.8, "trunk": 6.0, "leftLeg": 2.3, "rightLeg": 2.3}}, "circumference": {"neck": 31.4, "chest": 84.5, "abdomen": 72.3, "hip": 92.2, "rightArm": 27.3, "leftArm": 27.3, "rightThigh": 50.9, "leftThigh": 50.5}}}'
echo ""

echo "匯入 2025-05-20..."
curl -s -X POST "$API_BASE/records" \
  -H "Content-Type: application/json" \
  -H "X-Auth-Password: $PASSWORD" \
  -d '{"record": {"date": "2025-05-20", "weight": 56.4, "smm": 24.0, "bodyFatMass": 12.5, "pbf": 22.2, "bmi": 20.7, "inbodyScore": 79, "bmr": 1317, "whr": 0.78, "visceralFat": 4, "targetWeight": 57.2, "weightControl": 0.8, "fatControl": 0.6, "muscleControl": 0.2, "segments": {"lean": {"leftArm": 2.0, "rightArm": 2.0, "trunk": 18.4, "leftLeg": 7.4, "rightLeg": 7.5}, "fat": {"leftArm": 0.8, "rightArm": 0.8, "trunk": 5.6, "leftLeg": 2.2, "rightLeg": 2.2}}, "circumference": {"neck": 31.5, "chest": 83.6, "abdomen": 71.3, "hip": 91.5, "rightArm": 27, "leftArm": 26.8, "rightThigh": 50.4, "leftThigh": 50.2}}}'
echo ""

echo "匯入 2025-06-26..."
curl -s -X POST "$API_BASE/records" \
  -H "Content-Type: application/json" \
  -H "X-Auth-Password: $PASSWORD" \
  -d '{"record": {"date": "2025-06-26", "weight": 54.5, "smm": 23.7, "bodyFatMass": 11.1, "pbf": 20.3, "bmi": 20.0, "inbodyScore": 77, "bmr": 1308, "whr": 0.77, "visceralFat": 4, "targetWeight": 57.2, "weightControl": 2.7, "fatControl": 2.1, "muscleControl": 0.6, "segments": {"lean": {"leftArm": 1.9, "rightArm": 1.9, "trunk": 18.1, "leftLeg": 7.2, "rightLeg": 7.4}, "fat": {"leftArm": 0.7, "rightArm": 0.7, "trunk": 4.8, "leftLeg": 2.0, "rightLeg": 2.0}}, "circumference": {"neck": 30.8, "chest": 82.5, "abdomen": 69.5, "hip": 90.3, "rightArm": 26.2, "leftArm": 26.2, "rightThigh": 49.5, "leftThigh": 49.3}}}'
echo ""

echo "匯入 2025-07-31..."
curl -s -X POST "$API_BASE/records" \
  -H "Content-Type: application/json" \
  -H "X-Auth-Password: $PASSWORD" \
  -d '{"record": {"date": "2025-07-31", "weight": 54.6, "smm": 23.7, "bodyFatMass": 11.3, "pbf": 20.6, "bmi": 20.1, "inbodyScore": 77, "bmr": 1306, "whr": 0.77, "visceralFat": 4, "targetWeight": 57.2, "weightControl": 2.6, "fatControl": 1.9, "muscleControl": 0.7, "segments": {"lean": {"leftArm": 1.9, "rightArm": 1.9, "trunk": 18.2, "leftLeg": 7.3, "rightLeg": 7.5}, "fat": {"leftArm": 0.7, "rightArm": 0.7, "trunk": 4.9, "leftLeg": 2.0, "rightLeg": 2.1}}, "circumference": {"neck": 31.1, "chest": 82.6, "abdomen": 69.6, "hip": 90.5, "rightArm": 26.5, "leftArm": 26.4, "rightThigh": 49.6, "leftThigh": 49.5}}}'
echo ""

echo "匯入 2025-09-02..."
curl -s -X POST "$API_BASE/records" \
  -H "Content-Type: application/json" \
  -H "X-Auth-Password: $PASSWORD" \
  -d '{"record": {"date": "2025-09-02", "weight": 55.8, "smm": 24.1, "bodyFatMass": 12.1, "pbf": 21.7, "bmi": 20.5, "inbodyScore": 79, "bmr": 1314, "whr": 0.78, "visceralFat": 4, "targetWeight": 57.2, "weightControl": 1.4, "fatControl": 1.1, "muscleControl": 0.3, "segments": {"lean": {"leftArm": 2.0, "rightArm": 2.0, "trunk": 18.6, "leftLeg": 7.3, "rightLeg": 7.4}, "fat": {"leftArm": 0.7, "rightArm": 0.7, "trunk": 5.4, "leftLeg": 2.1, "rightLeg": 2.2}}, "circumference": {"neck": 31.9, "chest": 84.2, "abdomen": 71.5, "hip": 91.1, "rightArm": 27.2, "leftArm": 27.2, "rightThigh": 50, "leftThigh": 49.8}}}'
echo ""

echo "匯入 2025-09-30..."
curl -s -X POST "$API_BASE/records" \
  -H "Content-Type: application/json" \
  -H "X-Auth-Password: $PASSWORD" \
  -d '{"record": {"date": "2025-09-30", "weight": 58.6, "smm": 24.7, "bodyFatMass": 13.8, "pbf": 23.6, "bmi": 21.5, "inbodyScore": 80, "bmr": 1338, "whr": 0.79, "visceralFat": 5, "targetWeight": 58.2, "weightControl": -0.4, "fatControl": -0.4, "muscleControl": 0.0, "segments": {"lean": {"leftArm": 2.1, "rightArm": 2.1, "trunk": 19.1, "leftLeg": 7.4, "rightLeg": 7.5}, "fat": {"leftArm": 0.8, "rightArm": 0.8, "trunk": 6.4, "leftLeg": 2.4, "rightLeg": 2.4}}, "circumference": {"neck": 32.1, "chest": 85.9, "abdomen": 73.7, "hip": 92.9, "rightArm": 28.1, "leftArm": 28.1, "rightThigh": 51.4, "leftThigh": 51.2}}}'
echo ""

echo "匯入 2025-11-06..."
curl -s -X POST "$API_BASE/records" \
  -H "Content-Type: application/json" \
  -H "X-Auth-Password: $PASSWORD" \
  -d '{"record": {"date": "2025-11-06", "weight": 57.3, "smm": 24.5, "bodyFatMass": 12.9, "pbf": 22.4, "bmi": 21.0, "inbodyScore": 80, "bmr": 1330, "whr": 0.79, "visceralFat": 4, "targetWeight": 57.3, "weightControl": 0.0, "fatControl": 0.0, "muscleControl": 0.0, "segments": {"lean": {"leftArm": 2.1, "rightArm": 2.1, "trunk": 19.0, "leftLeg": 7.3, "rightLeg": 7.5}, "fat": {"leftArm": 0.8, "rightArm": 0.8, "trunk": 5.9, "leftLeg": 2.2, "rightLeg": 2.3}}, "circumference": {"neck": 32.3, "chest": 85.5, "abdomen": 73.0, "hip": 91.8, "rightArm": 27.7, "leftArm": 27.6, "rightThigh": 50.3, "leftThigh": 50.1}}}'
echo ""

echo "匯入 2025-12-02..."
curl -s -X POST "$API_BASE/records" \
  -H "Content-Type: application/json" \
  -H "X-Auth-Password: $PASSWORD" \
  -d '{"record": {"date": "2025-12-02", "weight": 59.1, "smm": 25.0, "bodyFatMass": 13.5, "pbf": 22.8, "bmi": 21.7, "inbodyScore": 82, "bmr": 1356, "whr": 0.78, "visceralFat": 5, "targetWeight": 59.1, "weightControl": 0.0, "fatControl": 0.0, "muscleControl": 0.0, "segments": {"lean": {"leftArm": 2.1, "rightArm": 2.1, "trunk": 19.2, "leftLeg": 7.5, "rightLeg": 7.6}, "fat": {"leftArm": 0.8, "rightArm": 0.8, "trunk": 6.2, "leftLeg": 2.3, "rightLeg": 2.4}}, "circumference": {"neck": 32.1, "chest": 85.8, "abdomen": 73.1, "hip": 93.2, "rightArm": 27.9, "leftArm": 27.9, "rightThigh": 51.5, "leftThigh": 51.3}}}'
echo ""

echo "匯入 2026-01-02..."
curl -s -X POST "$API_BASE/records" \
  -H "Content-Type: application/json" \
  -H "X-Auth-Password: $PASSWORD" \
  -d '{"record": {"date": "2026-01-02", "weight": 58.0, "smm": 24.9, "bodyFatMass": 12.7, "pbf": 21.9, "bmi": 21.3, "inbodyScore": 81, "bmr": 1348, "whr": 0.79, "visceralFat": 4, "targetWeight": 58.0, "weightControl": 0.0, "fatControl": 0.0, "muscleControl": 0.0, "segments": {"lean": {"leftArm": 2.1, "rightArm": 2.1, "trunk": 19.2, "leftLeg": 7.3, "rightLeg": 7.4}, "fat": {"leftArm": 0.8, "rightArm": 0.8, "trunk": 5.9, "leftLeg": 2.2, "rightLeg": 2.2}}, "circumference": {"neck": 31.9, "chest": 86.0, "abdomen": 73.2, "hip": 92.4, "rightArm": 27.8, "leftArm": 27.7, "rightThigh": 50.8, "leftThigh": 50.6}}}'
echo ""

echo "匯入 2026-02-24..."
curl -s -X POST "$API_BASE/records" \
  -H "Content-Type: application/json" \
  -H "X-Auth-Password: $PASSWORD" \
  -d '{"record": {"date": "2026-02-24", "weight": 59.4, "smm": 25.5, "bodyFatMass": 13.0, "pbf": 22.0, "bmi": 21.8, "inbodyScore": 82, "bmr": 1371, "whr": 0.79, "visceralFat": 4, "targetWeight": 59.4, "weightControl": 0.0, "fatControl": 0.0, "muscleControl": 0.0, "segments": {"lean": {"leftArm": 2.2, "rightArm": 2.2, "trunk": 19.5, "leftLeg": 7.5, "rightLeg": 7.6}, "fat": {"leftArm": 0.8, "rightArm": 0.8, "trunk": 6.0, "leftLeg": 2.2, "rightLeg": 2.3}}, "circumference": {"neck": 32.1, "chest": 86.6, "abdomen": 73.5, "hip": 93.2, "rightArm": 28.0, "leftArm": 28.0, "rightThigh": 51.4, "leftThigh": 51.2}}}'
echo ""

echo "匯入 2026-03-18..."
curl -s -X POST "$API_BASE/records" \
  -H "Content-Type: application/json" \
  -H "X-Auth-Password: $PASSWORD" \
  -d '{"record": {"date": "2026-03-18", "weight": 58.4, "smm": 25.0, "bodyFatMass": 13.0, "pbf": 22.3, "bmi": 21.5, "inbodyScore": 81, "bmr": 1350, "whr": 0.8, "visceralFat": 4, "targetWeight": 58.4, "weightControl": 0.0, "fatControl": 0.0, "muscleControl": 0.0, "segments": {"lean": {"leftArm": 2.2, "rightArm": 2.1, "trunk": 19.3, "leftLeg": 7.3, "rightLeg": 7.4}, "fat": {"leftArm": 0.8, "rightArm": 0.8, "trunk": 6.0, "leftLeg": 2.2, "rightLeg": 2.2}}, "circumference": {"neck": 32.0, "chest": 86.4, "abdomen": 73.8, "hip": 92.6, "rightArm": 27.8, "leftArm": 28.0, "rightThigh": 50.9, "leftThigh": 50.8}}}'
echo ""

echo "匯入 2026-04-19..."
curl -s -X POST "$API_BASE/records" \
  -H "Content-Type: application/json" \
  -H "X-Auth-Password: $PASSWORD" \
  -d '{"record": {"date": "2026-04-19", "weight": 60.0, "smm": 25.4, "bodyFatMass": 13.9, "pbf": 23.2, "bmi": 22.0, "inbodyScore": 82, "bmr": 1366, "whr": 0.8, "visceralFat": 5, "targetWeight": 59.9, "weightControl": -0.1, "fatControl": -0.1, "muscleControl": 0.0, "segments": {"lean": {"leftArm": 2.2, "rightArm": 2.2, "trunk": 19.4, "leftLeg": 7.3, "rightLeg": 7.4}, "fat": {"leftArm": 0.9, "rightArm": 0.9, "trunk": 6.6, "leftLeg": 2.3, "rightLeg": 2.3}}, "circumference": {"neck": 32.0, "chest": 87.2, "abdomen": 75.0, "hip": 93.5, "rightArm": 28.2, "leftArm": 28.2, "rightThigh": 51.5, "leftThigh": 51.2}}}'
echo ""

echo "匯入 2026-05-28..."
curl -s -X POST "$API_BASE/records" \
  -H "Content-Type: application/json" \
  -H "X-Auth-Password: $PASSWORD" \
  -d '{"record": {"date": "2026-05-28", "weight": 58.4, "smm": 25.2, "bodyFatMass": 12.7, "pbf": 21.8, "bmi": 21.5, "inbodyScore": 82, "bmr": 1356, "whr": 0.79, "visceralFat": 4, "targetWeight": 58.4, "weightControl": 0.0, "fatControl": 0.0, "muscleControl": 0.0, "segments": {"lean": {"leftArm": 2.2, "rightArm": 2.1, "trunk": 19.4, "leftLeg": 7.4, "rightLeg": 7.5}, "fat": {"leftArm": 0.8, "rightArm": 0.8, "trunk": 5.9, "leftLeg": 2.2, "rightLeg": 2.2}}, "circumference": {"neck": 32.3, "chest": 86.4, "abdomen": 73.5, "hip": 92.6, "rightArm": 28.0, "leftArm": 27.9, "rightThigh": 50.9, "leftThigh": 50.7}}}'
echo ""

echo "匯入 2026-07-01..."
curl -s -X POST "$API_BASE/records" \
  -H "Content-Type: application/json" \
  -H "X-Auth-Password: $PASSWORD" \
  -d '{"record": {"date": "2026-07-01", "weight": 57.7, "smm": 24.8, "bodyFatMass": 12.9, "pbf": 22.4, "bmi": 21.2, "inbodyScore": 81, "bmr": 1337, "whr": 0.8, "visceralFat": 4, "targetWeight": 57.7, "weightControl": 0.0, "fatControl": 0.0, "muscleControl": 0.0, "segments": {"lean": {"leftArm": 2.1, "rightArm": 2.1, "trunk": 19.2, "leftLeg": 7.3, "rightLeg": 7.3}, "fat": {"leftArm": 0.8, "rightArm": 0.8, "trunk": 6.0, "leftLeg": 2.2, "rightLeg": 2.2}}, "circumference": {"neck": 32.2, "chest": 86.1, "abdomen": 73.7, "hip": 92.2, "rightArm": 28.0, "leftArm": 27.8, "rightThigh": 50.7, "leftThigh": 50.5}}}'
echo ""

echo "全部匯入完成，重新整理網頁確認。"

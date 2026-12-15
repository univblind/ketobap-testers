#!/usr/bin/env bash
# 키토밥상 출시판 APK(1.18.x)를 조각으로 받아 합친다 — 주소는 urls.json(7일짜리 서명 주소, 비공개 저장소)
set -e
for p in aa ab ac ad; do curl -sfL -o "apk.part.$p" "$(python3 -c "import json;print(json.load(open('urls.json'))['apk.part.$p'])")"; done
cat apk.part.aa apk.part.ab apk.part.ac apk.part.ad > ketotable.apk

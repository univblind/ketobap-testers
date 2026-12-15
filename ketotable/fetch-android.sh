#!/usr/bin/env bash
# 키토밥상 출시판 APK(1.18.x)를 조각으로 받아 합친다 — 주소는 비밀값 KETOTABLE_URLS(base64 JSON). 저장소에 주소를 두지 않는다(공개 저장소)
set -e
: "${KETOTABLE_URLS:?KETOTABLE_URLS secret is missing}"
u() { printf %s "$KETOTABLE_URLS" | base64 -d | python3 -c "import json,sys;print(json.load(sys.stdin)[sys.argv[1]])" "$1"; }
for p in aa ab ac ad; do curl -sfL -o "apk.part.$p" "$(u apk.part.$p)"; done
cat apk.part.aa apk.part.ab apk.part.ac apk.part.ad > ketotable.apk

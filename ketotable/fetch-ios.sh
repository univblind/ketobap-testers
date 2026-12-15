#!/usr/bin/env bash
# 키토밥상 아이폰 시뮬레이터 앱(1.18.1, arm64)을 받아 푼다 — 주소는 비밀값 KETOTABLE_URLS(base64 JSON)
set -e
: "${KETOTABLE_URLS:?KETOTABLE_URLS secret is missing}"
curl -sfL -o sim.zip "$(printf %s "$KETOTABLE_URLS" | base64 -d | python3 -c "import json,sys;print(json.load(sys.stdin)['KetoTable-sim.zip'])")"
unzip -qo sim.zip

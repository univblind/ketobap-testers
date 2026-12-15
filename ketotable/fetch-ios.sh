#!/usr/bin/env bash
# 키토밥상 아이폰 시뮬레이터 앱(1.18.1, arm64)을 받아 푼다
set -e
curl -sfL -o sim.zip "$(python3 -c "import json;print(json.load(open('urls.json'))['KetoTable-sim.zip'])")"
unzip -qo sim.zip

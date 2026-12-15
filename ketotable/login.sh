#!/usr/bin/env bash
# 시험 계정으로 앱에 로그인 — logins.json 의 페르소나별 로그인 주소를 앱에 연다(시험 전에 만들고, 시험 뒤 세션을 끊는다)
set -e
cd "$(dirname "$0")"
URL=$(python3 -c "import json,os;print(json.load(open('logins.json'))[os.environ['PERSONA']])")
if [ "$(uname)" = Darwin ]; then xcrun simctl openurl booted "$URL"; else adb shell "am start -a android.intent.action.VIEW -d '$URL' com.ketobap.app" >/dev/null; fi
echo "login link opened"

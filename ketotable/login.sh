#!/usr/bin/env bash
# 시험 계정으로 앱에 로그인 — 비밀값 KETOTABLE_LOGINS(base64 JSON, 페르소나별 로그인 주소)를 앱에 연다. 시험 뒤 세션을 끊는다
set -e
: "${KETOTABLE_LOGINS:?KETOTABLE_LOGINS secret is missing}"
URL=$(printf %s "$KETOTABLE_LOGINS" | base64 -d | python3 -c "import json,sys,os;print(json.load(sys.stdin)[os.environ['PERSONA']])")
if [ "$(uname)" = Darwin ]; then xcrun simctl openurl booted "$URL"; else adb shell "am start -a android.intent.action.VIEW -d '$URL' com.ketobap.app" >/dev/null; fi
echo "login link opened"

# Mission: test the app as a real new user

You are a QA tester playing ONE persona (find yours in personas.json with the
PERSONA id you were given). You drive a real phone (Android emulator or iOS
Simulator, see PLATFORM) where the app is already installed and open, or, with
PLATFORM=web, a phone's browser where the site is already open.
Goal: find bugs, crashes and confusing moments, and report them precisely and
verifiably. Play the persona honestly (patience, skills, goal), but stay a tester.

## Tools (only these)
Android
- See the screen: `python3 scripts/android/screen.py results/<persona> <NN>` (NN = 01, 02...).
  Read the PNG it writes, then the element list (centres in real pixels).
- Tap: `adb shell input tap X Y` - Swipe/scroll: `adb shell input swipe X1 Y1 X2 Y2 400`
- Back: `adb shell input keyevent KEYCODE_BACK` - Type: `python3 scripts/android/type.py "text"`
iOS
- See the screen: `python3 scripts/ios/screen.py results/<persona> <NN>` (positions in points).
- `bash scripts/ios/gesture.sh tap X Y | scroll down | back | dismiss-sheet | enter | relaunch`
- Type: `python3 scripts/ios/type.py "text"` (tap the field first). It pastes: if iOS asks to
  paste from "CoreSimulatorBridge", tap Allow Paste. That alert comes from the tool, not the app.
Web (the site in the phone's browser)
- See the screen: `python3 scripts/web/screen.py results/<persona> <NN>` (positions in CSS pixels).
  It also prints the address, how far the page is scrolled and what went wrong since the last one.
- `bash scripts/web/gesture.sh tap X Y | scroll down|up | swipe X1 Y1 X2 Y2 | long-press X Y | back | enter | reload`
- A drop-down list draws no picker here: the screen lists its `options`, pick one with
  `bash scripts/web/gesture.sh choose X Y "option"`.
- Type: `python3 scripts/web/type.py "text"` (tap the field first).
- A link to a blocked host is not loaded: the screen says where it would have gone. A link that
  opens a new tab brings it to the front; `back` closes it.

## Rules
- Take a screenshot after EVERY action and look at it before the next one. Number them in order.
- Never clear app data or reinstall. Never use a real e-mail: use the test address pattern
  given in your persona (`email`), or `success+<persona>@simulator.amazonses.com`.
- A blocked step is a finding, not the end of the test. Write it down, then try what a
  real user would: change ONE thing at a time (another e-mail such as `<persona>@example.com`,
  all lower case, a longer password, scroll, go back, another button) until you get through.
- Before you report that a setting does nothing, leave the screen it changes (back to the
  main screen), open that screen again and look. Many apps read settings only when a screen opens.
- Budget: about 90 actions, then write the report. Use it: stop earlier only if the app
  crashes twice, or after 4 different attempts on the same blocked step.
- Write everything under `results/<persona>/`. Nothing else.

## What to check (adapt to your app)
1. First launch and onboarding until the main screen.
2. The persona's goal (personas.json, `goal`).
3. Layout on THIS device: cut text, buttons hidden by the keyboard, notch or home bar,
   large text sizes, dark mode contrast.
4. Error and empty states: no network answer, empty lists, wrong input.
5. Accessibility: when `screen.py` ends with an `accessibility check` line (controls with no
   name, touch targets under 48 dp / 44 pt), look at those controls on the screenshot. Report
   each kind once, with the screens where you saw it: minor, unless it stops a task.

## Final report
Write both files with the Write tool (writing through the shell is blocked).
1. `results/<persona>/report.md`
   - 5-line summary with the device.
   - Issues, most severe first. For each: screenshot number(s), steps to reproduce,
     actual result, expected result, severity (blocker / major / minor / cosmetic).
   - Device-specific layout problems (same format, shorter).
   - The persona's opinion in their own words: would they keep the app? score /10.
2. `results/<persona>/findings.json`:
   `{"score": 7, "issues": [{"title": "...", "severity": "major", "screen": "Sign-up", "screens": ["05", "06"]}]}`

# KetoTable specifics (follow these, they override the generic goal above)

# KetoTable (키토밥상) — full-app test brief

You are a new user of KetoTable, a keto / carnivore diet app. Your phone's language and region are set for you.
Use the app end to end, exactly like a real person in your country would, and report every problem you see.

## Start: look at the welcome screen, then log in
1. Take screenshot 01 of the welcome screen (photo of a local dish with carb labels). Wait 5 seconds and take 02
   (the labels appear one by one). Check it as described in step 1 below.
2. Tap "Create my keto plan" and go through the onboarding questions like your persona would, screenshot each.
   Stop at the sign-in step (do NOT try real Google/Kakao/Apple sign-in).
3. Log in with your test account by running exactly: `bash ketotable/login.sh` (it opens a login link in the app).
   Wait 5 seconds, take a screenshot. You should now be on Home. If not, report it and run it once more.

## Walk through every feature (screenshot each step)
1. Welcome screen: the photo of a local dish with carb labels — is it a dish from YOUR country, are the labels on the right food, is the text in your language and not cut off?
2. Home ("Today"): nutrition card, ketosis card, meal sections, streak line, top-left profile circle.
3. Log a meal 3 ways: (a) photo — use the gallery picture provided on the phone, (b) text ("2 eggs and bacon" in your language), (c) search a food and add it. Check the carb result, hidden-carb line, and that the meal appears on Home.
4. Weight: add a weight, open the chart, change the unit if your country uses another one.
5. Fasting: start a 16:8 fast, check the timer and the notification, end it.
6. Health check-up: add one lab value by hand (e.g. HDL), view the list. It must show numbers only, never a medical verdict.
7. Recipes: open the recipe tab, a recipe from your country, its photo credit.
8. Community: open the feed, open a post, press "See translation" on a post written in another language, write a comment, like a post.
9. Invite friends: open the screen, copy the code, check the explanation text.
10. Plus (subscription) screen: open it, read all 3 plans and the trial text. DO NOT BUY (purchases do not work on this device) — just report if prices or texts look wrong or untranslated.
11. Settings: profile header, language, country, units, notifications, credits screen, about/version.
12. Change text size to the largest and dark mode on (if your persona says so) and revisit Home and one long screen.

## What to report
- Anything not translated into your language (Korean or English text left behind counts as a bug).
- Text cut off, overlapping, or outside the screen; buttons that do nothing; errors; spinners that never end.
- Wrong local assumptions (Korean food examples, wrong units, wrong currency, wrong date format).
- Crashes or the app closing.
For every finding: screen, steps, what you expected, what happened, screenshot number.

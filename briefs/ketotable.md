# KetoTable (키토밥상) — full-app test brief

You are a new user of KetoTable, a keto / carnivore diet app. Your phone's language and region are set for you.
Use the app end to end, exactly like a real person in your country would, and report every problem you see.

## Log in
The app is already logged in with a test account through a deep link sent before you start. If you see the
welcome screen instead, first go through the onboarding ("Create my keto plan") up to the login step, take
screenshots of every step, then stop there and report it (do not try real Google/Kakao/Apple sign-in).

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

# ReelGuard spec

## 1. Product
ReelGuard is a 100% offline Android digital-wellbeing app. Tagline: "Control your reels, control your life" (Bengali: "রিলস নিয়ন্ত্রণে, জীবন নিয়ন্ত্রণে"). The user sets a daily limit on short-video reels (Facebook, Facebook Lite, Instagram, Instagram Lite, TikTok incl. Lite/Global, YouTube Shorts [optional toggle, default ON]). While a reels screen is open, a small black "Dynamic Island" style pill shows the live count. At the limit, a full-screen block screen appears. To continue, the user must do something deliberately effortful (math challenge, points, or a Chat Pass for messaging). The app is for the user's own good.

## 2. Hard constraints
- Fully offline: no login, no account, no backend, NO INTERNET permission. All data stays on the phone.
- Light: release APK 2-3 MB, runs on 1 GB RAM phones, Android 9 (API 28) to latest, all brands (Samsung, Xiaomi, Oppo, Vivo, Infinix, Pixel, Huawei...).
- Privacy: the AccessibilityService NEVER reads on-screen text, messages or passwords. It only uses package name, view IDs / structure and scroll events to decide whether a reels screen is open.
- Counting accuracy is the heart of the app: count only on a real reels screen (not home feed, chat, profile, search), exactly one count per swipe. The pill shows ONLY while a reels screen is open and disappears immediately when the user leaves it. These two things must be reliable; everything else depends on them.
- Detection rules must be written from REAL measured screen dumps from real devices, never from guesses (see roadmap steps 3-4).

## 3. Design source
Folder stitch_reelguard_android_app_ui/ at the project root:
- nocturne_focus/DESIGN.md = design system.
- reelguard_home_dashboard = Home, reelguard_usage_analytics = Stats, reelguard_settings_controls = Settings, reelguard_onboarding_step_1_language / _2_privacy / _3_accessibility / _4_battery_setup = Onboarding 1-4.
- Each folder has screen.png (visual source of truth) and code.html (exact texts, values, spacing). The HTML/Tailwind is REFERENCE ONLY: recreate natively in Jetpack Compose. NEVER use a WebView.
- Screens with no mock yet (build from the text in this spec using the same design tokens; if new mocks appear in that folder later, they win): floating pill, block screen, message-mode lock screen, math challenge screen, settings-lock dialog, How It Works & Privacy, diagnostics, Light and AMOLED variants.
- The final UI must match the mocks as exactly as practical.

## 4. Visual system
Dark-first, minimal, calm. Cards 20dp radius with a subtle 1dp border, big numerals, light animations. Bottom nav: Home, Stats, Settings (selected item has a soft mint pill indicator).
Dark colors: Background #0A0E14, Surface #111722, Card #161E2B, CardElevated #1C2635, Outline #263042, Primary mint #2EE6A6, Secondary sky #38BDF8, Warning/Streak amber #FFB547, Danger #FF6B6B, Text #F1F5F9, Subtext #8B97A8.
Light: Background #F4F7FA, Primary #0E9F6E (derive the rest consistently). AMOLED: pure black #000000 background.
Theme options: System / Dark / Light / AMOLED. Accent colors (6): Mint, Sky, Violet, Amber, Rose, Lime.
Progress color rule everywhere: <70% mint, 70-99% amber, 100% red.
Language: English (default), Bengali, and Auto; switchable inside the app without restart. Numbers always in English digits. Bengali text must render correctly and never be clipped (no fixed heights on text containers; test long strings).

## 5. Behavior (decisions)
- Limit modes: Reel Count / Time Only / Both. In Both mode the block triggers when EITHER limit is reached first.
- A reel is counted when a new reel becomes the current one (the first reel shown on entering the reels screen counts as 1). Swiping back to a previous reel is NOT counted. Auto-advance by the app is counted only if it is a real page change. Use debouncing so one swipe = one count. The exact rule will be finalized in step 4 using measured data.
- Block timing: with limit N, reels 1..N play normally; as soon as the user moves to reel N+1 the block screen appears (almost immediately).
- Time is measured only while a monitored reels screen is in the foreground and the screen is on.
- Daily reset at a user-chosen time (default 00:00). Count survives reboot and app kill. Handle timezone and clock changes safely.
- Notifications at 50%, 80%, 100% (each toggleable). Optional pill nudge every N reels.
- Block screen options: (a) Solve Math: first a "cooling down" wait of a few seconds, then 3 arithmetic questions (add/subtract; multiplication on harder levels) on our own custom number keypad; all correct => +5 reels (or +5 minutes in Time mode; both in Both mode); a wrong answer generates new questions; max 5 per day, difficulty rises each time. (b) Use Points: 10 points = +5 reels. Points are earned: +10 for finishing a day under the limit, +20 bonus on a 3-day streak. (c) Message Mode / Chat Pass: 5/10/15 minutes, max 3 per day, can be started from Home even before the limit is reached. While active, messaging works but if a reels screen is detected the user is immediately pushed back (to back/home) and sees "Reels are locked! You are in Message Mode."; reels are not counted; the pill shows "Chat 04:32" countdown. On YouTube it opens nothing (no messaging there). (d) Return to Home Screen.
- Math and Points extensions share one daily cap of 5 ("max extensions per day"). Chat Pass has its own cap of 3.
- Settings Lock (toggle): raising the limit or turning protection off requires a math challenge + 30 s wait. Lowering the limit is always free. This applies to the Home target chips too (10/20/30/50): lowering is free, raising needs the lock if enabled.
- Android does not let an app prevent the user from disabling the accessibility service or uninstalling. We do NOT fight that. We show a "Protection Inactive" banner with a Fix button (only ONE banner at a time) and may post a notification when the service stops.
- The pill: never blocks touches, never always-on-top outside reels, settings for size, top offset, position (Top Center/Left/Right), "show only on reels screen", Debug Mode. Draw it with a lightweight custom View via an accessibility overlay window (no SYSTEM_ALERT_WINDOW permission). Spring animation on count change.
- Streak = consecutive days finished under the limit. Stats keep 90 days of history on device. Export/Import as JSON file, Clear All Data with confirmation.
- Hidden Diagnostics screen: tap the version text 7 times (device info, monitored app versions, detection log).

## 6. Architecture decisions
- Single module "app", Kotlin, Jetpack Compose + Material 3. No material-icons-extended (draw needed icons as vector drawables), no Navigation library (simple state-based navigation), no DI framework (manual DI), no image libraries.
- Room (SQLite) for daily stats, per-app stats, points, challenge/pass state and history. Settings in SharedPreferences (the service needs fast synchronous reads) exposed as StateFlow.
- Service overlays (pill, block screen) must apply the same theme, accent and language as the app. If Compose is used inside the service, correctly set up lifecycle/saved-state owners.
- Release build: R8 minify + shrinkResources, locale filters for en and bn only, allowBackup=false (we have JSON export).
- Compatibility: handle Android 9-latest, Android 13+ "restricted settings" for sideloaded APKs, Android 13+ notification permission, and OEM background killers (Xiaomi, Oppo, Vivo, Samsung, Huawei, Infinix): launch the correct settings screen per brand, with safe fallbacks if an intent is missing.

## 7. Roadmap
0 foundation + spec; 1 UI (all screens, fake data, theme, i18n); 2 data layer; 3 measurement tools (Screen Structure Dump + event log); 4 detection + counting + pill; 5 limits, block screen, challenge, points, chat pass, settings lock; 6 onboarding/permissions wiring; 7 optimization, hardening, release.

# ReelGuard Screen Inventory & Spec Comparison

This inventory catalogs all design screens, their components, texts, interactive states, and deviations between the design mocks in `stitch_reelguard_android_app_ui/` and the master specification in `docs/REELGUARD_SPEC.md`.

---

## 1. Home Dashboard (`reelguard_home_dashboard/`)

- **Purpose:** Primary hub showing live daily reel consumption, protection status, target plan selection, Chat Pass quick trigger, and monitored app breakdown.
- **Components:**
  - Header with app title ("ReelGuard"), tagline ("Control your reels, control your life"), Streak pill (`🔥 7d`), Points pill (`⭐ 20p`).
  - Protection Status Banner ("Protection Active • last seen 2s ago", shield icon with green indicator dot).
  - Main Circular Progress Gauge Card:
    - Large center count display (Space Grotesk `12`).
    - Subtext "Target: 30 reels".
    - Inner time badge (`01m 13s / 30m`).
    - Progress ring arc (Mint `#2EE6A6` for 40% consumed).
    - Status footer: "Within Safe Limits", "40% Consumed".
  - Today's Target Plan Card ("Today's Target Plan", "Custom Rule" action link):
    - Target chips: `10 reels`, `20 reels`, `30 reels` (Active badge), `50 reels`.
  - Chat Pass Quick Trigger Button (`Start 5-min Chat Pass` with timer icon).
  - Today's App Breakdown Card ("Today's App Breakdown", "4 apps monitored"):
    - Monitored app list rows with icons, progress bars, reel counts, and time (Facebook: 3 reels • 28s).
  - Bottom Navigation Bar (Home [Active], Stats, Settings).
- **Texts:** "Control your reels, control your life", "Protection Active", "Target: 30 reels", "Today's Target Plan", "Start 5-min Chat Pass", "Today's App Breakdown".
- **States:**
  - Optimal state (<70% consumed, Mint `#2EE6A6`).
  - Warning state (70-99% consumed, Amber `#FFB547`).
  - Limit reached state (100% consumed, Red `#FF6B6B`).
  - Inactive Protection banner state ("Protection Inactive", Fix button).
- **Spec Differences (Mocks vs. REELGUARD_SPEC.md):**
  1. *Tagline in Mock:* Mock shows "Control your reels, control your life" in English. Spec notes Bengali tagline option ("রিলস নিয়ন্ত্রণে, জীবন নিয়ন্ত্রণে").
  2. *Target Plan Chips:* Mock shows chip options 10, 20, 30, 50 reels. Spec mentions these target chips on Home and states that raising the limit requires Settings Lock (if enabled), while lowering is always free.
  3. *App Breakdown:* Mock displays "4 apps monitored" with Facebook list item. Spec defines monitored apps as Facebook, Facebook Lite, Instagram, Instagram Lite, TikTok (incl. Lite/Global), YouTube Shorts (optional toggle, default ON).

---

## 2. Usage Analytics / Stats (`reelguard_usage_analytics/`)

- **Purpose:** 7-day and 90-day historical analytics, daily reel count bar chart, key telemetry summary metrics, and per-app breakdown.
- **Components:**
  - Header: "Usage Analytics", "Past 7 days reels and focus breakdown", "LIVE SYNC" badge.
  - Bar Chart Card ("PACING HORIZON - Daily Reel Count", "Safe Pace" badge):
    - Horizontal threshold line at `Daily Limit: 30`.
    - 7 vertical bars (Monday–Sunday) color-coded by limit status (Green <30, Red >=30).
    - Footer note: "Friday exceeded threshold", "6 of 7 safe".
  - 2x2 Telemetry Metric Cards:
    - Weekly Total (`148 reels total`, `-18% vs last wk`).
    - Daily Average (`21.1 reels/day`, `8.9 below limit`).
    - Best Day (`Tuesday`, `15 reels viewed`, `Record restraint`).
    - Current Streak (`7 Days unbroken monitoring`, `+20 pts` badge).
  - Today's App Breakdown Card (Instagram Reels: 11 reels; TikTok: 3 reels; YouTube Shorts: 2 reels).
  - Privacy Guarantee Card ("Zero-Knowledge Telemetry - 90 days of history stored safely on your device. 100% offline, never synced to any cloud.").
  - Bottom Navigation Bar (Stats [Active]).
- **Texts:** "Usage Analytics", "Daily Reel Count", "Weekly Total", "Daily Average", "Best Day", "Current Streak", "Zero-Knowledge Telemetry".
- **States:** Chart bars render Mint for compliant days and Red for days exceeding limit.
- **Spec Differences:**
  1. *History Range:* Spec states history is kept for 90 days on device with JSON Export/Import capabilities. Mock visualizes the 7-day bar chart overview.

---

## 3. Settings & Controls (`reelguard_settings_controls/`)

- **Purpose:** Configuration control plane for limits, limit modes, monitored apps, themes, language, reminders, and nudges.
- **Components:**
  - Header: "Settings & Controls", "Configure limits, apps, and appearance".
  - Limits & Budget Card ("Limits & Budget", "Active" badge):
    - Limit Mode Selector: Segmented toggle (`Reel Count`, `Time Only`, `Both`).
    - Daily Reel Limit Slider (`30 reels`, `-` / `+` steppers, bounds 5–100 reels).
    - Daily Time Limit Slider (`30 mins`, bounds 10m–120m).
    - Daily Reset Time Picker (`00:00 AM (Midnight)`).
  - Monitored Apps Card ("Monitored Apps - Platforms with active hook defense", "6 Active"):
    - Toggle switches for Facebook, Facebook Lite, Instagram, Instagram Lite, TikTok, YouTube Shorts (`OPTIONAL` badge).
  - Theme & Appearance Card ("Theme & Appearance"):
    - Base Theme selector cards (`System`, `Dark` [Selected], `Light`, `AMOLED Black`).
    - Accent Luminescence color swatches (Mint, Sky, Violet, Amber, Rose, Lime).
  - Language Card ("Language - Interface localization"):
    - Segmented selector (`Auto`, `English` [Selected], `বাংলা`).
  - Reminders & Nudges Card:
    - Toggles for `50% Warning`, `80% Warning`, `100% Limit`.
    - Stepper for `Nudge in pill every N reels` (`5 reels`).
  - Bottom Navigation Bar (Settings [Active]).
- **Texts:** "Limits & Budget", "Monitored Apps", "Theme & Appearance", "Language", "Reminders & Nudges".
- **States:** All toggle switches, radio themes, accent swatches, and limit mode segments reflect active selection states.
- **Spec Differences:**
  1. *Settings Lock Toggle:* Spec mentions a Settings Lock toggle requiring a math challenge + 30s wait when raising limits or turning protection off. Mock does not explicitly render the lock toggle switch inside this settings card view.

---

## 4. Onboarding Step 1: Language (`reelguard_onboarding_step_1_language/`)

- **Purpose:** First-run onboarding step for setting initial app language and introducing the core tagline.
- **Components:**
  - Progress Header ("Step 1 of 4", step indicator bar, "Skip" button).
  - Hero Graphic: Glowing green shield icon inside dark concentric circles.
  - Main Title: "Take back your time".
  - Subtitle: "ReelGuard helps you set healthy boundaries on short videos without guilt, judgment, or cloud tracking."
  - Language Selection Card ("Choose Language / ভাষা নির্বাচন করুন"):
    - Option 1: `English` (Selected, green checkmark icon).
    - Option 2: `বাংলা` (Bengali).
  - Primary Action Button (`Continue →` in Mint `#2EE6A6`).
  - Subtext: "You can change language anytime in settings".
- **Texts:** "Step 1 of 4", "Take back your time", "Choose Language / ভাষা নির্বাচন করুন", "Continue".
- **Spec Differences:** Matches spec requirements for onboarding language setup.

---

## 5. Onboarding Step 2: Privacy (`reelguard_onboarding_step_2_privacy/`)

- **Purpose:** Educating the user on ReelGuard's 100% offline, zero-data-collection architecture before requesting permissions.
- **Components:**
  - Progress Header ("STEP 2 OF 4", step indicator bar, "Skip" button).
  - Hero Graphic: Lock icon with user shield badge.
  - Title: "100% Private & Secure".
  - Subtitle: "Your privacy is non-negotiable. ReelGuard is engineered to work strictly on your device."
  - Feature Points Card:
    - `Never reads text or passwords` ("ReelGuard only detects when a reels player container is rendered on screen. It cannot see your messages, comments, passwords, or personal feeds.").
    - `Works fully offline` ("Zero cloud servers, zero analytics SDKs, and zero telemetry. All stats stay on your phone.").
    - `No account, no permissions` ("No email, no phone number, and zero INTERNET permission declared in AndroidManifest.").
    - Verification Chip: `VERIFIED 0KB NETWORK USAGE`.
  - Primary Action Button (`Next: Permissions →`).
  - Subtext Link: "Read full privacy architecture".
- **Texts:** "100% Private & Secure", "Never reads text or passwords", "Works fully offline", "No account, no permissions", "Next: Permissions".
- **Spec Differences:** Matches spec privacy constraints.

---

## 6. Onboarding Step 3: Accessibility (`reelguard_onboarding_step_3_accessibility/`)

- **Purpose:** Guiding the user through enabling Accessibility Service permission with prominent disclosures and Android 13+ restricted settings guidance.
- **Components:**
  - Progress Header ("STEP 3 OF 4", step indicator bar, "Skip" button).
  - Title: "Turn on Accessibility".
  - Subtitle: "Required only to detect when a short video is active on screen."
  - Prominent Disclosure Card ("User Protection Shield"):
    - Bullet 1: "Reads screen view IDs and scroll events to determine if Reels/Shorts player is open."
    - Bullet 2: "Never reads chat, text inputs, user profiles, or camera."
    - Bullet 3: "Does not transmit any information outside your device."
    - Bullet 4: "Can be paused or revoked at any time in Settings."
  - Android 13+ Setup Guide Card ("Android 13+ Setup Guide"):
    - Step 1: Tap 'ReelGuard' in Accessibility and press OK.
    - Step 2: Open App Info (or long press app icon).
    - Step 3: Tap top-right 3-dot menu > 'Allow restricted settings'.
    - Step 4: Return here and turn the service ON.
    - OEM Tip Box: "On Samsung: look under 'Installed apps'. On Xiaomi/Oppo/Vivo: look under 'Downloaded services'."
  - Primary Action Button (`Open Accessibility Settings`).
  - Secondary Action Button (`Check Again`).
- **Texts:** "Turn on Accessibility", "Prominent Disclosure", "Android 13+ Setup Guide", "Open Accessibility Settings".
- **Spec Differences:** Fully matches Android 13+ and OEM accessibility onboarding requirements in spec.

---

## 7. Onboarding Step 4: Battery & Auto-Start (`reelguard_onboarding_step_4_battery_setup/`)

- **Purpose:** Guiding the user to disable OEM battery optimizations so background reels counting stays alive.
- **Components:**
  - Progress Header ("STEP 4 OF 4", "Setup Complete", "Skip" button).
  - Title: "Keep ReelGuard running".
  - Subtitle: "Prevent Android aggressive battery savers from killing the background reels counter."
  - Auto-Start & Battery Optimization Card:
    - Explanation: "OEM systems kill background accessibility services when idle. Whitelist ReelGuard to ensure accurate counting."
    - Brand Selector Chips: `Xiaomi (MIUI/HyperOS)` [Selected], `Samsung (OneUI)`, `Oppo/Vivo/Realme`, `Pixel/Stock`.
    - Recommended Procedure Box: "Allow autostart in Security > Battery Saver > Choose No restrictions."
    - Action Button: `Open Auto-Start Settings`.
  - Foreground Service Notification Card:
    - Toggle Switch: `Foreground Service Notification` [ON].
    - Subtext: "Shows an ongoing subtle notification to keep service alive in RAM without battery draining wake-locks."
    - Badge: `Low Memory Killer Exemption Active`.
  - Primary Action Button (`Start ReelGuard →`).
  - Subtext: "All safety checks passed".
- **Texts:** "Keep ReelGuard running", "Auto-Start & Battery Optimization", "Foreground Service Notification", "Start ReelGuard".
- **Spec Differences:** Matches spec compatibility requirements for OEM background killers.

---

## 8. Floating Pill Overlay (`reelguard_floating_pill_overlay/`)

- **Purpose:** Non-intrusive live reels counter and status pill floating at top-center of active video player feeds.
- **Components:**
  - Small rounded black pill (`bg-[#081421]/95`, 1dp stroke `#263042`).
  - Tiny progress ring arc / status icon.
  - Live count text ("12 / 30").
- **5 Required States:**
  1. *Mint State:* `<70%` consumed ("12 / 30", `#2EE6A6` arc).
  2. *Amber State:* `70-99%` consumed ("25 / 30", `#FFB547` arc).
  3. *Red State:* `100%` limit reached ("30 / 30", `#FF6B6B` arc).
  4. *Time Mode State:* "12/30 · 08:20 left" (`#38BDF8` timer icon).
  5. *Chat Pass State:* "Chat 04:32" (`#2EE6A6` chat icon).
- **Spec Differences:** Mock created directly from spec requirements.

---

## 9. Block Screen (`reelguard_block_screen/`)

- **Purpose:** Full-screen intervention triggered immediately when daily reels or time limit is reached.
- **Components:**
  - Top "ReelGuard" shield capsule badge with pulse dot.
  - Title: "Today's Limit Reached!".
  - Subtitle: "Stop scrolling and get back to life".
  - Stats box: `20 / 20 reels · 3 / 20 mins`.
  - Cooling countdown state: "Take a breath... 5" with calm red accent ring.
  - 4 Action Buttons:
    1. Filled Primary: `Solve Math (+5 Reels) • 5/5 Left`
    2. Tonal Container: `Use 10 Points (+5 Reels) • Balance: 20`
    3. Outline: `Message Mode (5-min Chat Pass)`
    4. Text Quiet: `Return to Home Screen`
- **Spec Differences:** Mock created directly from spec requirements; uses calm, non-punitive red `#FF6B6B`.

---

## 10. Message Mode Lock Screen (`reelguard_message_mode_lock/`)

- **Purpose:** Full-screen intervention when user attempts to open a reels feed while a Chat Pass / Message Mode is active.
- **Components:**
  - Top bar with Back button and title "Message Mode Active".
  - Hero graphic with lock + chat icons.
  - Main Title: "Reels are locked!".
  - Subtitle Badge: "You are in Message Mode (04:32 left)".
  - Mode Rules Card: Video Feeds Blocked, Direct Messaging Unlocked, Automatic Expiry.
  - Bottom Button: `Return to Home Screen`.
- **Spec Differences:** Mock created directly from spec requirements.

---

## 11. Solve Math Challenge Screen (`reelguard_solve_math/`)

- **Purpose:** Effortful arithmetic challenge to earn +5 extra reels.
- **Components:**
  - Header: "Solve Math Challenge", "Question 1 of 3".
  - Equation Card: Large equation (`14 + 27 = ?`), user answer display box.
  - Custom Numeric Keypad: 0-9 keys, Backspace (`⌫`), Submit (`✓`).
  - Wrong answer alert state ("Incorrect answer. Try again!").
  - Success state card ("+5 Reels Unlocked! Great job!").
- **Spec Differences:** Mock created directly from spec requirements.

---

## 12. Settings Lock Dialog (`reelguard_settings_lock_dialog/`)

- **Purpose:** Modal friction lock when modifying protection settings or raising limits.
- **Components:**
  - Dimmed background overlay.
  - Modal card with header shield icon ("Settings Protection").
  - Math challenge box (`9 × 6 = ?`), answer input field.
  - Countdown timer capsule ("Wait 30s before unlock").
  - Action buttons: `Cancel` and `Confirm & Unlock` (disabled during countdown).
- **Spec Differences:** Mock created directly from spec requirements.

---

## 13. How It Works & Privacy Screen (`reelguard_how_it_works_privacy/`)

- **Purpose:** Comprehensive technical transparency document explaining accessibility usage and offline guarantees.
- **Components:**
  - Hero Card: `100% OFFLINE & PRIVATE` ("Your data never leaves your phone").
  - Accessibility Service Guarantee Card: View IDs & scroll gesture detection allowed; text/messages/passwords strictly prohibited.
  - Telemetry Card: Zero trackers, 100% encrypted local storage.
  - Hardware Technical Proof Card: Explicit `INTERNET` permission omission notice.
- **Spec Differences:** Mock created directly from spec requirements.

---

## 14. Screens in Spec With No Image Folder Mock
The following screens/views defined in `docs/REELGUARD_SPEC.md` do not have an image folder in `stitch_reelguard_android_app_ui/` and are built directly from spec tokens:
1. **Hidden Diagnostics Screen:** Triggered by tapping version text 7 times (displays device specs, monitored app version detection, accessibility event log).
2. **Light Theme Variant:** Light background `#F4F7FA`, primary `#0E9F6E`, surface `#FFFFFF`.
3. **AMOLED Pure Black Variant:** Background `#000000`.

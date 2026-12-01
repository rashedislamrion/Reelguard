# ReelGuard

**Control your reels, control your life.** *(রিলস নিয়ন্ত্রণে, জীবন নিয়ন্ত্রণে)*

[![Platform](https://img.shields.io/badge/Platform-Android%209%2B%20(API%2028%2B)-3DDC84?logo=android&logoColor=white)](https://developer.android.com)
[![Language](https://img.shields.io/badge/Language-Kotlin%202.0-7F52FF?logo=kotlin&logoColor=white)](https://kotlinlang.org)
[![UI](https://img.shields.io/badge/UI-Jetpack%20Compose%20%2B%20Material%203-4285F4?logo=jetpackcompose&logoColor=white)](https://developer.android.com/jetpack/compose)
[![Privacy](https://img.shields.io/badge/Privacy-100%25%20Offline%20%7C%20No%20Internet%20Permission-2EE6A6)](#privacy--security)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

ReelGuard is a **100% offline, privacy-first Android digital-wellbeing application** built with Kotlin and Jetpack Compose. It helps users track and mindfully limit short-video consumption across social platforms without accounts, cloud tracking, or intrusive permissions.

---

## Vision & Purpose

Short-video feeds (Reels, Shorts, TikTok) are engineered for endless passive scrolling. ReelGuard puts control back in the user's hands by providing real-time awareness while watching, enforcing user-defined daily limits, and introducing deliberate, effortful friction when a limit is reached—while keeping messaging and normal app usage accessible.

---

## Feature Implementation Status

> **Current Stage:** **Phase 0 (Foundation & Specification)** — Project setup, Gradle configuration, theme foundation, architecture skeletons, complete technical specifications, and UI design mockups are in place. Core detection, persistence, and interactive screens are scheduled in the [Roadmap](#roadmap).

### Implemented (Foundation)
- [x] Single-module Android Gradle project (`compileSdk = 35`, `minSdk = 28`, `targetSdk = 35`)
- [x] Jetpack Compose & Material 3 setup (`composeBom = 2024.10.01`, `kotlin = 2.0.21`)
- [x] Release build optimization configured (R8 minification, resource shrinking, `en` & `bn` locale filters)
- [x] Privacy-enforced `AndroidManifest.xml` (`INTERNET` permission explicitly removed, `allowBackup="false"`)
- [x] Dark-first color palette, typography, and `ReelGuardTheme` (`ui/theme/`)
- [x] `MainActivity` Compose entrypoint with placeholder screen
- [x] Package skeletons for `ui`, `domain`, `data`, `service`, `overlay`, and `util`
- [x] Complete product specification ([`REELGUARD_SPEC.md`](docs/REELGUARD_SPEC.md)), screen inventory ([`SCREEN_INVENTORY.md`](docs/SCREEN_INVENTORY.md)), and design tokens ([`DESIGN_TOKENS.md`](docs/DESIGN_TOKENS.md))
- [x] UI design reference mockups (`stitch_reelguard_android_app_ui/`)

### Planned (In Roadmap)
- [ ] Full Jetpack Compose UI screens (Home Dashboard, Usage Analytics, Settings & Controls, 4-step Onboarding, Block Screen, Math Challenge, Message Mode Lock)
- [ ] Local persistence layer (Room SQLite for 90-day stats/streaks/points + SharedPreferences `StateFlow` for synchronous service reads)
- [ ] `AccessibilityService`-based reels screen detection & swipe counting (Facebook, Facebook Lite, Instagram, Instagram Lite, TikTok, YouTube Shorts)
- [ ] Floating Dynamic Island-style live counter pill overlay (via accessibility overlay window, no `SYSTEM_ALERT_WINDOW` required)
- [ ] Limit enforcement (Reel Count, Time Only, Both) with 50% / 80% / 100% threshold notifications
- [ ] Mindful friction & extensions: Math Challenge, Points & Streaks, Message Mode (Chat Pass), and Settings Lock
- [ ] Bilingual runtime switching (English & Bengali) and Light / Dark / AMOLED / System themes with 6 accent colors
- [ ] JSON export/import and OEM background-restriction onboarding helpers

---

## UI Design References (Mockups)

> *Note: The images below are UI design mockups from [`stitch_reelguard_android_app_ui/`](stitch_reelguard_android_app_ui/) representing the target design. Live app screenshots will replace these once UI implementation is complete.*

| Home Dashboard | Usage Analytics | Settings & Controls |
| :---: | :---: | :---: |
| ![Home Dashboard Mockup](stitch_reelguard_android_app_ui/reelguard_home_dashboard/screen.png) | ![Usage Analytics Mockup](stitch_reelguard_android_app_ui/reelguard_usage_analytics/screen.png) | ![Settings Mockup](stitch_reelguard_android_app_ui/reelguard_settings_controls/screen.png) |

| Onboarding: Language | Onboarding: Privacy | Onboarding: Accessibility |
| :---: | :---: | :---: |
| ![Onboarding Step 1](stitch_reelguard_android_app_ui/reelguard_onboarding_step_1_language/screen.png) | ![Onboarding Step 2](stitch_reelguard_android_app_ui/reelguard_onboarding_step_2_privacy/screen.png) | ![Onboarding Step 3](stitch_reelguard_android_app_ui/reelguard_onboarding_step_3_accessibility/screen.png) |

---

## Architecture Overview

ReelGuard follows a clean, lightweight, single-module (`:app`) architecture designed for minimal APK footprint (target 2–3 MB release APK) and smooth performance even on 1 GB RAM devices:

- **`ui/`** — Jetpack Compose screens, components, and Material 3 theme (`Color.kt`, `Type.kt`, `Theme.kt`) with simple state-based navigation (no heavy navigation or DI frameworks).
- **`domain/`** — Core business rules: limit evaluation, streak/points calculation, math challenge generation, and Message Mode state.
- **`data/`** — On-device storage (planned Room SQLite for 90-day history + SharedPreferences for fast synchronous reads by the service).
- **`service/`** — `AccessibilityService` for reels screen detection and swipe/time tracking.
- **`overlay/`** — Lightweight custom-view floating pill and full-screen block/lock overlays.
- **`util/`** — Localization, OEM battery-settings helpers, and JSON backup utilities.

---

## Technology Stack

- **Language:** Kotlin (`2.0.21`)
- **UI Framework:** Jetpack Compose + Material 3 (`composeBom 2024.10.01`)
- **Minimum SDK:** Android 9.0 (API 28)
- **Target / Compile SDK:** Android 15 (API 35)
- **Java Compatibility:** JDK 17
- **Build System:** Gradle Kotlin DSL (`agp 9.4.1`) with R8 minification & resource shrinking

---

## Project Structure

```text
Reelguard/
├── app/
│   ├── build.gradle.kts
│   ├── proguard-rules.pro
│   └── src/
│       ├── main/
│       │   ├── AndroidManifest.xml
│       │   ├── java/com/reelguard/app/
│       │   │   ├── MainActivity.kt
│       │   │   ├── data/DataSkeleton.kt
│       │   │   ├── domain/DomainSkeleton.kt
│       │   │   ├── overlay/OverlaySkeleton.kt
│       │   │   ├── service/ServiceSkeleton.kt
│       │   │   ├── ui/
│       │   │   │   ├── UiSkeleton.kt
│       │   │   │   ├── screens/ScreensSkeleton.kt
│       │   │   │   └── theme/ (Color.kt, Theme.kt, Type.kt)
│       │   │   └── util/UtilSkeleton.kt
│       │   └── res/
│       ├── test/
│       └── androidTest/
├── docs/
│   ├── REELGUARD_SPEC.md
│   ├── SCREEN_INVENTORY.md
│   └── DESIGN_TOKENS.md
├── stitch_reelguard_android_app_ui/   # UI design mockups & HTML references
├── gradle/
│   └── libs.versions.toml
├── build.gradle.kts
├── settings.gradle.kts
├── gradle.properties
├── LICENSE
├── CONTRIBUTING.md
├── SECURITY.md
├── CHANGELOG.md
└── CODE_OF_CONDUCT.md
```

---

## Installation & Build Instructions

### Prerequisites
- **Android Studio** (Ladybug or newer recommended)
- **JDK 17**
- **Android SDK 35**

### Clone & Build

```bash
# Clone the repository
git clone https://github.com/rashedislamrion/Reelguard.git
cd Reelguard

# Build the debug APK
./gradlew assembleDebug

# Run unit tests
./gradlew test
```

The generated debug APK will be located at `app/build/outputs/apk/debug/app-debug.apk`.

---

## Privacy & Security

ReelGuard is engineered with a zero-knowledge, offline-first guarantee:
- **No Internet Permission:** `android.permission.INTERNET` is explicitly stripped via `tools:node="remove"` in [`AndroidManifest.xml`](app/src/main/AndroidManifest.xml).
- **No Cloud Backup:** `android:allowBackup="false"` ensures local data never leaves the device automatically.
- **Strict Accessibility Scope:** Detection relies exclusively on package names, view IDs/hierarchy, and scroll events—never reading text, messages, or passwords.

See [`SECURITY.md`](SECURITY.md) for more details.

---

## Roadmap

As defined in [`docs/REELGUARD_SPEC.md`](docs/REELGUARD_SPEC.md):
- **Step 0:** Foundation, Gradle setup, architecture skeletons, and specification *(Current)*
- **Step 1:** Complete Jetpack Compose UI screens, theming, and English/Bengali localization
- **Step 2:** Local data layer (Room + SharedPreferences `StateFlow`)
- **Step 3:** Device measurement tools (Screen Structure Dump & event logging)
- **Step 4:** Reels detection engine, swipe counting, and floating pill overlay
- **Step 5:** Daily limits, block screen, Math Challenge, Points, Chat Pass, and Settings Lock
- **Step 6:** Onboarding flow, permissions, and OEM battery optimization helpers
- **Step 7:** Performance optimization, hardening, and release build

---

## Contributing

Contributions, bug reports, and suggestions are welcome! Please read [`CONTRIBUTING.md`](CONTRIBUTING.md) and [`CODE_OF_CONDUCT.md`](CODE_OF_CONDUCT.md) before submitting a pull request.

---

## License

This project is licensed under the **MIT License** — see the [`LICENSE`](LICENSE) file for details.

---

## Developer

**Rashed Islam Rion**
- GitHub: [@rashedislamrion](https://github.com/rashedislamrion)

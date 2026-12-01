# Contributing to ReelGuard

Thank you for your interest in contributing to **ReelGuard**!

## Development Philosophy

ReelGuard is designed around three strict principles:
1. **100% Offline & Zero Telemetry:** Never introduce network requests, analytics SDKs, or the `INTERNET` permission.
2. **Privacy-First Detection:** `AccessibilityService` logic must only inspect package names, view IDs/structure, and scroll events—never on-screen text, messages, or passwords.
3. **Lightweight & Accessible:** Keep APK size small (no heavy image libraries, no `material-icons-extended`, no bloated dependencies) and ensure compatibility from Android 9 (API 28) upward.

## Getting Started

1. Fork the repository and clone your fork:
   ```bash
   git clone https://github.com/rashedislamrion/Reelguard.git
   ```
2. Open the project in **Android Studio** (Ladybug or newer recommended) with **JDK 17**.
3. Ensure Android SDK 35 is installed (see `app/build.gradle.kts`).
4. Build the debug APK to verify your environment:
   ```bash
   ./gradlew assembleDebug
   ```

## Coding Guidelines

- Follow official Kotlin coding conventions (`kotlin.code.style=official`).
- Use Jetpack Compose and Material 3 with the design tokens defined in `docs/DESIGN_TOKENS.md` and `app/src/main/java/com/reelguard/app/ui/theme/`.
- Keep changes focused and aligned with `docs/REELGUARD_SPEC.md`.
- Support both English (`en`) and Bengali (`bn`) strings cleanly without fixed-height clipping.

## Submitting a Pull Request

1. Create a feature branch from `main` (`git checkout -b feat/your-feature`).
2. Use [Conventional Commits](https://www.conventionalcommits.org/) for commit messages (e.g., `feat:`, `fix:`, `docs:`, `chore:`).
3. Verify `./gradlew assembleDebug` and unit tests (`./gradlew test`) pass before opening a PR.
4. Describe your changes clearly, referencing the relevant roadmap step or spec section.

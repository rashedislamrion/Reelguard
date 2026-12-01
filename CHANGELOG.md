# Changelog

All notable changes to **ReelGuard** will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- Project foundation and Gradle Kotlin DSL setup (`compileSdk = 35`, `minSdk = 28`, Jetpack Compose + Material 3).
- Explicit `INTERNET` permission removal and `allowBackup="false"` privacy configuration in `AndroidManifest.xml`.
- R8 minification, resource shrinking, and `en`/`bn` locale filtering in `app/build.gradle.kts`.
- Core dark color palette, typography, and `ReelGuardTheme` in `ui/theme/`.
- Placeholder `MainActivity` Compose entrypoint.
- Architectural package skeletons (`ui`, `domain`, `data`, `service`, `overlay`, `util`).
- Complete product & technical specification (`docs/REELGUARD_SPEC.md`), screen inventory (`docs/SCREEN_INVENTORY.md`), and design tokens (`docs/DESIGN_TOKENS.md`).
- UI design reference mockups and HTML references in `stitch_reelguard_android_app_ui/`.
- GitHub repository documentation (`README.md`, `LICENSE`, `CONTRIBUTING.md`, `SECURITY.md`, `CHANGELOG.md`, `CODE_OF_CONDUCT.md`).

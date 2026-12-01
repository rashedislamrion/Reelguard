# Security & Privacy Policy

## Privacy Architecture

ReelGuard is built to be **100% offline**:
- `android.permission.INTERNET` is explicitly removed in `app/src/main/AndroidManifest.xml` (`tools:node="remove"`).
- No user accounts, cloud sync, crash-reporting SDKs, or third-party trackers are used.
- `android:allowBackup="false"` is configured in `AndroidManifest.xml` to prevent unintended cloud backups.
- The planned `AccessibilityService` is strictly restricted from reading on-screen text, private messages, or passwords; it relies solely on package names, view IDs/hierarchy, and scroll events.

## Supported Versions

ReelGuard is currently in early active development (`v1.0` foundation). Security fixes will be applied directly to the main development branch.

## Reporting a Vulnerability

If you discover a security or privacy vulnerability (for example, unintended data exposure, permission escalation, or AccessibilityService over-collection):

1. **Do not** open a public GitHub issue with exploit details.
2. Contact the maintainer (**Rashed Islam Rion**) privately via GitHub profile or open a private security advisory on the repository if enabled.
3. Provide a clear description of the issue, steps to reproduce, and potential impact.

We will acknowledge reports promptly and work on a fix before public disclosure.

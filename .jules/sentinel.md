## 2026-04-03 - [CRITICAL] Remove hardcoded YouTube API Key from secrets.dart
**Vulnerability:** The `youtubeApiKey` in `lib/secrets.dart` contained a hardcoded placeholder/value. Committing real API keys exposes them publicly, potentially leading to unauthorized access and quota exhaustion.
**Learning:** Hardcoded API keys are a major security risk, especially in public repositories or client-side applications. They should be injected at build time rather than stored in the source code.
**Prevention:** Use `String.fromEnvironment('YOUTUBE_API_KEY', defaultValue: '')` to securely retrieve configuration at build time via the `--dart-define` flag, ensuring secrets are never committed to the repository.

## 2024-05-24 - Hardcoded Secrets Pattern
**Vulnerability:** A placeholder API key string was hardcoded in `lib/secrets.dart` which could lead developers to directly copy-paste sensitive credentials like YouTube API Keys directly into the file.
**Learning:** Flutter build arguments via `--dart-define` provide a way to inject environment variables. Directly hardcoding secrets poses a severe risk of accidental commits of credentials into the source code repository.
**Prevention:** Always use `String.fromEnvironment('YOUTUBE_API_KEY', defaultValue: '')` or similar to retrieve keys at build time, preventing secrets from being tracked in version control systems.

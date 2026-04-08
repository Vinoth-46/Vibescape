## 2025-04-08 - Hardcoded YouTube API Key Removed

**Vulnerability:** A hardcoded YouTube Data API key was found in `lib/secrets.dart` and directly imported and used in `lib/services/youtube_music_service.dart`.
**Learning:** Hardcoded credentials can easily be leaked if the code repository is shared or publicly accessible, leading to potential unauthorized access and quota abuse. Retrieving sensitive configuration values securely via compilation arguments prevents leakage.
**Prevention:** Avoid committing API keys to version control. Always pass sensitive credentials using build environments like `--dart-define` (`String.fromEnvironment`) or environment files injected at runtime.
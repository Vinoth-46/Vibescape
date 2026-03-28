## 2024-05-17 - [Hardcoded YouTube API Key]
**Vulnerability:** A hardcoded YouTube API key was found in `lib/secrets.dart` and accessed by `YouTubeMusicService`. This exposes sensitive credentials in the source code.
**Learning:** API keys and sensitive credentials should never be committed to source control. They should be injected at build time.
**Prevention:** Use `const String.fromEnvironment('YOUTUBE_API_KEY')` to read build-time variables, and pass them via `--dart-define=YOUTUBE_API_KEY=<your_key>` during the build process. Provide a graceful fallback if the key is empty.

## 2024-05-24 - [Fix Hardcoded Secrets]
**Vulnerability:** A hardcoded YouTube API key (`YOUR_API_KEY_HERE`) was present in `lib/secrets.dart` intended for users to overwrite. This pattern leads to API keys being accidentally committed and exposed when users provide their actual keys.
**Learning:** Hardcoding placeholder secrets in configuration files that are checked into source control often leads to unintentional secret leaks by contributors.
**Prevention:** Use environment variables (e.g., `--dart-define=YOUTUBE_API_KEY=...`) to inject secrets at build time rather than storing them in code. This ensures secrets are kept out of source control entirely.

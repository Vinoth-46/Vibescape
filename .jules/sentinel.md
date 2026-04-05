
## 2024-05-18 - Hardcoded API Key Placeholder
**Vulnerability:** A dummy API key string 'YOUR_API_KEY_HERE' was found in `lib/secrets.dart`. While not a real key, this pattern encourages developers to hardcode real secrets directly into source files.
**Learning:** Configurations shouldn't contain fields meant to be overridden with real secrets in source code.
**Prevention:** Use `String.fromEnvironment('YOUTUBE_API_KEY')` to inject secrets via `--dart-define` at build time, eliminating the need to modify source files locally.

## 2024-05-24 - [Fix Hardcoded Secrets Pattern]
**Vulnerability:** The codebase encouraged developers to paste their YouTube API key directly into `lib/secrets.dart`, resulting in a high risk of committing secrets to the public repository.
**Learning:** Hardcoded placeholders encourage bad security practices because they prompt users to directly modify the file containing the API key in a way that Git tracks by default.
**Prevention:** Always use environment variables (`String.fromEnvironment('YOUTUBE_API_KEY')` in Flutter) combined with build commands (`--dart-define=YOUTUBE_API_KEY=...`) to inject secrets at build time rather than storing them in the source code.

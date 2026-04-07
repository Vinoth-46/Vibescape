## 2024-04-07 - [Remove Hardcoded Secret]
**Vulnerability:** Found a hardcoded API key placeholder in `lib/secrets.dart` which violates security best practices.
**Learning:** API keys should be injected dynamically via environment variables rather than hardcoded into source control to prevent secrets leakage.
**Prevention:** Use `String.fromEnvironment` to inject API keys.

## 2024-05-28 - [CRITICAL] Hardcoded API Keys and Battery Drain
**Vulnerability:** Hardcoded YouTube API key in `lib/secrets.dart` and battery drain due to unmanaged `StreamController` and `Timer` in `AudioPlayerController`.
**Learning:** Hardcoding secrets exposes them in the repository, posing a critical security risk. Unmanaged periodic timers and streams without proper cleanup in `dispose()` methods lead to memory leaks and significant battery drain.
**Prevention:** Retrieve API keys dynamically at runtime using `String.fromEnvironment`. Always manage stream controllers with a cached `StreamController.broadcast` that listens and cancels timers correctly, and ensure all controllers extending `ChangeNotifier` implement a `dispose()` method to clean up resources.

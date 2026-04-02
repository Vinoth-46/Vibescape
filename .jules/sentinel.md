## 2025-02-18 - [CRITICAL] Fix hardcoded YouTube API Key

**Vulnerability:** A hardcoded API key was found in `lib/secrets.dart` (`static const String youtubeApiKey = 'YOUR_API_KEY_HERE';`). Even if it's meant as a placeholder, it represents a pattern of storing secrets in the codebase, which is a critical security vulnerability.
**Learning:** Secrets should never be committed or hardcoded in source control. Even placeholders can lead to accidental commits of real keys.
**Prevention:** Use environment variables at build time using `--dart-define=YOUTUBE_API_KEY=<your_key>` and retrieve it via `const String.fromEnvironment('YOUTUBE_API_KEY', defaultValue: '')`.

## 2025-02-18 - [HIGH] Fix battery drain due to unmanaged Streams/Timers

**Vulnerability:** Missing `dispose` method in `AudioPlayerController` leading to memory leak and battery drain. There is also a manual `Stream.periodic` in `AudioPlayerController.positionStream` but `audio_service` v0.18+ position should be handled appropriately.
**Learning:** Controllers extending `ChangeNotifier` must implement `dispose()` to clean up resources like Streams, Timers, and other subscriptions. Unmanaged periodic streams or timers run indefinitely, draining the battery.
**Prevention:** Always implement `dispose()` and cancel all active timers and stream subscriptions when the controller is destroyed. Additionally, position streams should ideally be cached `StreamController.broadcast` that start a `Timer.periodic` on `onListen` and cancel it on `onCancel`.

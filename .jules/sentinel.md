## 2024-05-24 - Fixed API Key hardcoding in YouTubeMusicService and Battery draining issue
**Vulnerability:** YouTube API key was hardcoded in `Secrets` class. And a memory/battery drain was happening due to `Stream.periodic` in `AudioPlayerController` not being canceled.
**Learning:** Hardcoded API keys are a high security risk. Background tasks without proper cleanup drain battery.
**Prevention:** Use Dart's `--dart-define` for environment variables and use `String.fromEnvironment`. Always dispose `Stream` controllers and cancel `Timer` instances when they are not needed.

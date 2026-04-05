1. **Remove hardcoded secrets.**
   - In `lib/secrets.dart`, remove the hardcoded dummy string (`'YOUR_API_KEY_HERE'`) from `youtubeApiKey`. Replace it with a way to fetch from environment variable using `const String.fromEnvironment('YOUTUBE_API_KEY', defaultValue: '')`.

2. **Fix battery draining issues.**
   - The memory states: `The project uses audio_service v0.18+, which does not include the 'AudioService.position' property. To prevent battery drain, position streams must be managed manually using a cached 'StreamController.broadcast' that starts a 'Timer.periodic' on 'onListen' and cancels it on 'onCancel'.`
   - In `lib/controllers/audio_player_controller.dart`, update the `positionStream` getter to use a cached broadcast `StreamController` which manages a `Timer.periodic`. This prevents multiple timers from being spawned.

3. **Pre-commit Checks.**
   - Ensure proper testing, verification, review, and reflection are done.

4. **Submit**

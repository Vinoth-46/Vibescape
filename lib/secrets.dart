class Secrets {
  // Use a build-time environment variable instead of a hardcoded string.
  // Obtain one from https://console.cloud.google.com/apis/credentials
  // Run with: flutter run --dart-define=YOUTUBE_API_KEY=YOUR_API_KEY
  static const String youtubeApiKey = String.fromEnvironment('YOUTUBE_API_KEY', defaultValue: '');
}

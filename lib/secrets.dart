class Secrets {
  // Obtain one from https://console.cloud.google.com/apis/credentials
  // Pass it during build using --dart-define=YOUTUBE_API_KEY=your_key
  static const String youtubeApiKey = String.fromEnvironment('YOUTUBE_API_KEY', defaultValue: '');
}

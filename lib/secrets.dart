class Secrets {
  // Obtain one from https://console.cloud.google.com/apis/credentials
  // Passed using --dart-define=YOUTUBE_API_KEY=YOUR_KEY
  static const String youtubeApiKey = String.fromEnvironment('YOUTUBE_API_KEY');
}

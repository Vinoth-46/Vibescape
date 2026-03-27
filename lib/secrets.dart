class Secrets {
  // Pass the API key using the command line argument:
  // --dart-define=YOUTUBE_API_KEY=<your_key>
  // Obtain one from https://console.cloud.google.com/apis/credentials
  static const String youtubeApiKey = String.fromEnvironment('YOUTUBE_API_KEY', defaultValue: '');
}

class Secrets {
  // Obtain one from https://console.cloud.google.com/apis/credentials
  static const String youtubeApiKey = String.fromEnvironment('YOUTUBE_API_KEY', defaultValue: '');
}

class Secrets {
  // Use --dart-define=YOUTUBE_API_KEY=your_key at build time
  // Do NOT hardcode API keys in source code!
  static const String youtubeApiKey = String.fromEnvironment('YOUTUBE_API_KEY', defaultValue: '');
}

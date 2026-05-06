class AppConstants {
  const AppConstants._();

  static const String appTitle = 'AI Ticket Generator';

  static const String openAiBaseUrl = 'https://api.openai.com/v1';
  static const String openAiModel = 'gpt-4.1-mini';

  static const int connectTimeoutMs = 15000;
  static const int receiveTimeoutMs = 30000;
  static const int sendTimeoutMs = 30000;
  static const int retryCount = 2;

  static const int maxBriefCharacters = 12000;
}

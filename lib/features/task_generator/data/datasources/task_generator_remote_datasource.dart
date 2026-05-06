import 'package:dio/dio.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/utils/app_constants.dart';
import '../../../../core/utils/prompt_builder.dart';

abstract class TaskGeneratorRemoteDataSource {
  Future<String> generateFromBrief(String brief);
}

class TaskGeneratorRemoteDataSourceImpl
    implements TaskGeneratorRemoteDataSource {
  TaskGeneratorRemoteDataSourceImpl({required Dio dio, required String apiKey})
    : _dio = dio,
      _apiKey = apiKey;

  final Dio _dio;
  final String _apiKey;

  @override
  Future<String> generateFromBrief(String brief) async {
    if (_apiKey.isEmpty) {
      throw ConfigurationException(
        'Missing OPENAI_API_KEY. Add it to the .env file.',
      );
    }

    final response = await _dio.post<Map<String, dynamic>>(
      '/chat/completions',
      data: <String, dynamic>{
        'model': AppConstants.openAiModel,
        'temperature': 0.1,
        'response_format': {'type': 'json_object'},
        'messages': <Map<String, String>>[
          {'role': 'system', 'content': PromptBuilder.systemPrompt},
          {'role': 'user', 'content': PromptBuilder.userPrompt(brief)},
        ],
      },
    );

    final data = response.data;
    if (data == null) {
      throw ApiException(message: 'API returned an empty payload.');
    }

    final choices = data['choices'];
    if (choices is! List || choices.isEmpty) {
      throw ApiException(message: 'API response did not include choices.');
    }

    final firstChoice = choices.first;
    if (firstChoice is! Map<String, dynamic>) {
      throw ApiException(message: 'API returned malformed choice payload.');
    }

    final message = firstChoice['message'];
    if (message is! Map<String, dynamic>) {
      throw ApiException(
        message: 'API response did not include message content.',
      );
    }

    final content = message['content'];
    if (content is! String || content.trim().isEmpty) {
      throw ApiException(message: 'Model returned empty content.');
    }

    return content;
  }
}

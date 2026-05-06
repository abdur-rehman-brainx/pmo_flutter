class ApiException implements Exception {
  ApiException({required this.message, this.statusCode});

  final String message;
  final int? statusCode;
}

class ParseException implements Exception {
  ParseException(this.message);

  final String message;
}

class ConfigurationException implements Exception {
  ConfigurationException(this.message);

  final String message;
}

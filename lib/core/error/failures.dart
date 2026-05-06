abstract class Failure {
  const Failure({required this.message, this.code});

  final String message;
  final String? code;
}

class ValidationFailure extends Failure {
  const ValidationFailure({required super.message, super.code});
}

class UnsupportedInputFailure extends Failure {
  const UnsupportedInputFailure({required super.message, super.code});
}

class ConfigurationFailure extends Failure {
  const ConfigurationFailure({required super.message, super.code});
}

class NetworkFailure extends Failure {
  const NetworkFailure({required super.message, super.code});
}

class RateLimitFailure extends Failure {
  const RateLimitFailure({required super.message, super.code});
}

class ServerFailure extends Failure {
  const ServerFailure({required super.message, super.code});
}

class ParsingFailure extends Failure {
  const ParsingFailure({required super.message, super.code});
}

class UnknownFailure extends Failure {
  const UnknownFailure({required super.message, super.code});
}

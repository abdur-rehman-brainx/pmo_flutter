import 'app_constants.dart';

class SanitizedInput {
  const SanitizedInput({required this.content, required this.wasTruncated});

  final String content;
  final bool wasTruncated;
}

class InputSanitizer {
  const InputSanitizer._();

  static SanitizedInput sanitizeBrief(String input) {
    final trimmed = input.trim();
    if (trimmed.length <= AppConstants.maxBriefCharacters) {
      return SanitizedInput(content: trimmed, wasTruncated: false);
    }

    return SanitizedInput(
      content: trimmed.substring(0, AppConstants.maxBriefCharacters),
      wasTruncated: true,
    );
  }
}

import 'dart:convert';

import '../../../../core/error/exceptions.dart';
import '../../domain/entities/generated_plan.dart';
import 'ticket_item_model.dart';

class GeneratedPlanModel extends GeneratedPlan {
  const GeneratedPlanModel({
    required super.summary,
    required super.clarifications,
    required super.tickets,
    super.warnings,
  });

  factory GeneratedPlanModel.fromRawContent(String rawContent) {
    final warnings = <String>[];
    final jsonString = _extractJson(rawContent);
    final decoded = json.decode(jsonString);

    if (decoded is! Map<String, dynamic>) {
      throw ParseException('AI returned JSON in an unexpected shape.');
    }

    final summary = (decoded['summary'] as String?)?.trim();
    if (summary == null || summary.isEmpty) {
      warnings.add('Summary missing from AI response.');
    }

    final clarificationsRaw = decoded['clarifications'];
    final clarifications = clarificationsRaw is List
        ? clarificationsRaw
              .whereType<String>()
              .map((e) => e.trim())
              .where((e) => e.isNotEmpty)
              .toList()
        : <String>[];

    if (clarificationsRaw != null && clarificationsRaw is! List) {
      warnings.add('Clarifications field had invalid type and was normalized.');
    }

    final ticketsRaw = decoded['tickets'];
    final tickets = <TicketItemModel>[];
    if (ticketsRaw is List) {
      for (final item in ticketsRaw) {
        tickets.add(
          TicketItemModel.fromJson(
            item is Map<String, dynamic> ? item : null,
            warnings: warnings,
          ),
        );
      }
    } else {
      warnings.add('Tickets field missing or invalid. No tickets generated.');
    }

    return GeneratedPlanModel(
      summary: summary ?? 'No summary was returned by the model.',
      clarifications: clarifications,
      tickets: tickets,
      warnings: warnings,
    );
  }

  static String _extractJson(String content) {
    final trimmed = content.trim();
    if (trimmed.isEmpty) {
      throw ParseException('AI returned an empty response.');
    }

    if (trimmed.startsWith('{') && trimmed.endsWith('}')) {
      return trimmed;
    }

    final codeFence = RegExp(r'```(?:json)?\s*([\s\S]*?)```');
    final fenceMatch = codeFence.firstMatch(trimmed);
    if (fenceMatch != null) {
      final fencedBody = fenceMatch.group(1)?.trim();
      if (fencedBody != null &&
          fencedBody.startsWith('{') &&
          fencedBody.endsWith('}')) {
        return fencedBody;
      }
    }

    final start = trimmed.indexOf('{');
    final end = trimmed.lastIndexOf('}');
    if (start != -1 && end != -1 && end > start) {
      return trimmed.substring(start, end + 1);
    }

    throw ParseException('AI response is not valid JSON.');
  }
}

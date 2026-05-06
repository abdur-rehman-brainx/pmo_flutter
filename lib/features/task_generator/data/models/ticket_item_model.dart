import '../../domain/entities/ticket_item.dart';

class TicketItemModel extends TicketItem {
  const TicketItemModel({
    required super.title,
    required super.description,
    required super.acceptanceCriteria,
    required super.priority,
  });

  factory TicketItemModel.fromJson(
    Map<String, dynamic>? json, {
    List<String>? warnings,
  }) {
    final safeJson = json ?? <String, dynamic>{};

    final rawPriority = (safeJson['priority'] as String?)?.trim() ?? '';
    final normalized = rawPriority.toLowerCase();

    final priority = switch (normalized) {
      'low' => TicketPriority.low,
      'medium' => TicketPriority.medium,
      'high' => TicketPriority.high,
      'critical' => TicketPriority.critical,
      _ => TicketPriority.medium,
    };

    if (rawPriority.isEmpty ||
        priority == TicketPriority.medium && normalized != 'medium') {
      warnings?.add(
        'Unknown or missing priority "$rawPriority". Defaulted to Medium.',
      );
    }

    final criteriaRaw = safeJson['acceptanceCriteria'];
    final criteria = criteriaRaw is List
        ? criteriaRaw
              .whereType<String>()
              .map((e) => e.trim())
              .where((e) => e.isNotEmpty)
              .toList()
        : <String>[];

    return TicketItemModel(
      title: (safeJson['title'] as String?)?.trim().isNotEmpty == true
          ? (safeJson['title'] as String).trim()
          : 'Untitled ticket',
      description:
          (safeJson['description'] as String?)?.trim().isNotEmpty == true
          ? (safeJson['description'] as String).trim()
          : 'No description provided.',
      acceptanceCriteria: criteria,
      priority: priority,
    );
  }
}

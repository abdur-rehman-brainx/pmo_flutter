import 'package:equatable/equatable.dart';

import 'ticket_item.dart';

class GeneratedPlan extends Equatable {
  const GeneratedPlan({
    required this.summary,
    required this.clarifications,
    required this.tickets,
    this.warnings = const [],
  });

  final String summary;
  final List<String> clarifications;
  final List<TicketItem> tickets;
  final List<String> warnings;

  @override
  List<Object?> get props => [summary, clarifications, tickets, warnings];
}

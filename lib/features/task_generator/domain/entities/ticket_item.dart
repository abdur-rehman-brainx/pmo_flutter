import 'package:equatable/equatable.dart';

enum TicketPriority { low, medium, high, critical }

extension TicketPriorityX on TicketPriority {
  String get label {
    switch (this) {
      case TicketPriority.low:
        return 'Low';
      case TicketPriority.medium:
        return 'Medium';
      case TicketPriority.high:
        return 'High';
      case TicketPriority.critical:
        return 'Critical';
    }
  }
}

class TicketItem extends Equatable {
  const TicketItem({
    required this.title,
    required this.description,
    required this.acceptanceCriteria,
    required this.priority,
  });

  final String title;
  final String description;
  final List<String> acceptanceCriteria;
  final TicketPriority priority;

  @override
  List<Object?> get props => [title, description, acceptanceCriteria, priority];
}

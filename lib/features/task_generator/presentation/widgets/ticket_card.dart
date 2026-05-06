import 'package:flutter/material.dart';

import '../../domain/entities/ticket_item.dart';

class TicketCard extends StatelessWidget {
  const TicketCard({super.key, required this.ticket});

  final TicketItem ticket;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    ticket.title,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                Chip(label: Text(ticket.priority.label)),
              ],
            ),
            const SizedBox(height: 8),
            Text(ticket.description),
            const SizedBox(height: 12),
            Text(
              'Acceptance Criteria',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 6),
            if (ticket.acceptanceCriteria.isEmpty)
              const Text('- No acceptance criteria provided.')
            else
              ...ticket.acceptanceCriteria.map((item) => Text('- $item')),
          ],
        ),
      ),
    );
  }
}

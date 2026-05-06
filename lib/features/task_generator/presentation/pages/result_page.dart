import 'package:flutter/material.dart';

import '../../domain/entities/generated_plan.dart';
import '../widgets/info_banner.dart';
import '../widgets/section_card.dart';
import '../widgets/ticket_card.dart';

class ResultPage extends StatelessWidget {
  const ResultPage({super.key, required this.plan});

  final GeneratedPlan plan;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Generated Results')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SectionCard(title: 'Project Summary', child: Text(plan.summary)),
          const SizedBox(height: 12),
          SectionCard(
            title: 'Clarifications Needed',
            child: plan.clarifications.isEmpty
                ? const Text('No clarifications requested.')
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: plan.clarifications
                        .map((item) => Text('- $item'))
                        .toList(),
                  ),
          ),
          const SizedBox(height: 12),
          if (plan.warnings.isNotEmpty) ...[
            InfoBanner(
              message: 'Parsing warnings: ${plan.warnings.join(' | ')}',
              backgroundColor: Colors.orange.shade100,
            ),
            const SizedBox(height: 12),
          ],
          Text('Tickets', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          if (plan.tickets.isEmpty)
            const Text('No tickets were generated.')
          else
            ...plan.tickets.map((ticket) => TicketCard(ticket: ticket)),
        ],
      ),
    );
  }
}

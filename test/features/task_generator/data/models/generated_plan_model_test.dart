import 'package:flutter_test/flutter_test.dart';
import 'package:pmo_flutter/features/task_generator/data/models/generated_plan_model.dart';
import 'package:pmo_flutter/features/task_generator/domain/entities/ticket_item.dart';

void main() {
  group('GeneratedPlanModel.fromRawContent', () {
    test('parses a valid JSON response', () {
      const raw = '''
{
  "summary": "Build a mobile app",
  "clarifications": ["Need login provider"],
  "tickets": [
    {
      "title": "Setup auth",
      "description": "Implement auth flow",
      "acceptanceCriteria": ["User can sign in"],
      "priority": "High"
    }
  ]
}
''';

      final model = GeneratedPlanModel.fromRawContent(raw);

      expect(model.summary, 'Build a mobile app');
      expect(model.clarifications, hasLength(1));
      expect(model.tickets, hasLength(1));
      expect(model.tickets.first.priority, TicketPriority.high);
    });

    test('handles missing fields with fallbacks', () {
      const raw = '''
{
  "tickets": [{}]
}
''';

      final model = GeneratedPlanModel.fromRawContent(raw);

      expect(model.summary, isNotEmpty);
      expect(model.tickets.first.title, 'Untitled ticket');
      expect(model.warnings, isNotEmpty);
    });

    test('throws when response is not json', () {
      expect(
        () => GeneratedPlanModel.fromRawContent('not-json'),
        throwsException,
      );
    });
  });
}

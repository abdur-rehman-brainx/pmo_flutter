import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pmo_flutter/core/utils/result.dart';
import 'package:pmo_flutter/features/task_generator/domain/entities/generated_plan.dart';
import 'package:pmo_flutter/features/task_generator/domain/usecases/generate_tickets_from_brief.dart';
import 'package:pmo_flutter/features/task_generator/presentation/bloc/task_generator_bloc.dart';
import 'package:pmo_flutter/features/task_generator/presentation/pages/input_page.dart';

class _MockGenerateTicketsFromBrief extends Mock
    implements GenerateTicketsFromBrief {}

void main() {
  testWidgets('Input page renders correctly', (WidgetTester tester) async {
    final usecase = _MockGenerateTicketsFromBrief();
    when(() => usecase.call(any())).thenAnswer(
      (_) async => const Success(
        GeneratedPlan(summary: 'Summary', clarifications: [], tickets: []),
      ),
    );

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider(
          create: (_) => TaskGeneratorBloc(usecase),
          child: const InputPage(),
        ),
      ),
    );

    expect(find.text('Client Brief Input'), findsOneWidget);
    expect(find.text('Generate Tickets'), findsOneWidget);
  });
}

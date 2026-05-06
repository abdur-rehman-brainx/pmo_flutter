import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pmo_flutter/core/error/failures.dart';
import 'package:pmo_flutter/core/utils/result.dart';
import 'package:pmo_flutter/features/task_generator/domain/entities/generated_plan.dart';
import 'package:pmo_flutter/features/task_generator/domain/entities/ticket_item.dart';
import 'package:pmo_flutter/features/task_generator/domain/usecases/generate_tickets_from_brief.dart';
import 'package:pmo_flutter/features/task_generator/presentation/bloc/task_generator_bloc.dart';
import 'package:pmo_flutter/features/task_generator/presentation/bloc/task_generator_event.dart';
import 'package:pmo_flutter/features/task_generator/presentation/bloc/task_generator_state.dart';

class _MockGenerateTicketsFromBrief extends Mock
    implements GenerateTicketsFromBrief {}

void main() {
  late GenerateTicketsFromBrief usecase;

  setUp(() {
    usecase = _MockGenerateTicketsFromBrief();
  });

  blocTest<TaskGeneratorBloc, TaskGeneratorState>(
    'emits error when brief is empty',
    build: () => TaskGeneratorBloc(usecase),
    act: (bloc) => bloc.add(const GenerateRequested()),
    expect: () => [
      const TaskGeneratorState(
        status: TaskGeneratorStatus.error,
        errorMessage: 'Client brief cannot be empty.',
      ),
    ],
  );

  blocTest<TaskGeneratorBloc, TaskGeneratorState>(
    'emits loading then success when usecase succeeds',
    build: () {
      when(() => usecase.call(any())).thenAnswer(
        (_) async => Success(
          GeneratedPlan(
            summary: 'Summary',
            clarifications: const [],
            tickets: const [
              TicketItem(
                title: 'T1',
                description: 'D1',
                acceptanceCriteria: ['C1'],
                priority: TicketPriority.medium,
              ),
            ],
          ),
        ),
      );
      return TaskGeneratorBloc(usecase);
    },
    act: (bloc) {
      bloc
        ..add(const BriefChanged('Build an app'))
        ..add(const GenerateRequested());
    },
    expect: () => [
      const TaskGeneratorState(brief: 'Build an app'),
      const TaskGeneratorState(
        status: TaskGeneratorStatus.loading,
        brief: 'Build an app',
      ),
      isA<TaskGeneratorState>().having(
        (s) => s.status,
        'status',
        TaskGeneratorStatus.success,
      ),
    ],
  );

  blocTest<TaskGeneratorBloc, TaskGeneratorState>(
    'emits loading then error when usecase fails',
    build: () {
      when(() => usecase.call(any())).thenAnswer(
        (_) async => const FailureResult(
          NetworkFailure(
            message: 'Request timed out. Check your connection and retry.',
          ),
        ),
      );
      return TaskGeneratorBloc(usecase);
    },
    act: (bloc) {
      bloc
        ..add(const BriefChanged('Build an app'))
        ..add(const GenerateRequested());
    },
    expect: () => [
      const TaskGeneratorState(brief: 'Build an app'),
      const TaskGeneratorState(
        status: TaskGeneratorStatus.loading,
        brief: 'Build an app',
      ),
      const TaskGeneratorState(
        status: TaskGeneratorStatus.error,
        brief: 'Build an app',
        errorMessage: 'Request timed out. Check your connection and retry.',
      ),
    ],
  );
}

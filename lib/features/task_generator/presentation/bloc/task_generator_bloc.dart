import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/utils/input_sanitizer.dart';
import '../../../../core/utils/result.dart';
import '../../domain/usecases/generate_tickets_from_brief.dart';
import 'task_generator_event.dart';
import 'task_generator_state.dart';

class TaskGeneratorBloc extends Bloc<TaskGeneratorEvent, TaskGeneratorState> {
  TaskGeneratorBloc(this._generateTicketsFromBrief)
    : super(const TaskGeneratorState()) {
    on<BriefChanged>(_onBriefChanged);
    on<GenerateRequested>(_onGenerateRequested);
    on<RetryRequested>(_onRetryRequested);
  }

  final GenerateTicketsFromBrief _generateTicketsFromBrief;

  void _onBriefChanged(BriefChanged event, Emitter<TaskGeneratorState> emit) {
    emit(state.copyWith(brief: event.brief, clearError: true));
  }

  Future<void> _onGenerateRequested(
    GenerateRequested event,
    Emitter<TaskGeneratorState> emit,
  ) async {
    final sanitized = InputSanitizer.sanitizeBrief(state.brief);
    if (sanitized.content.isEmpty) {
      emit(
        state.copyWith(
          status: TaskGeneratorStatus.error,
          errorMessage: 'Client brief cannot be empty.',
          clearGeneratedPlan: true,
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        status: TaskGeneratorStatus.loading,
        brief: sanitized.content,
        inputWarning: sanitized.wasTruncated
            ? 'Input was truncated to fit the maximum allowed length.'
            : null,
        clearError: true,
      ),
    );

    final result = await _generateTicketsFromBrief(sanitized.content);
    switch (result) {
      case Success():
        emit(
          state.copyWith(
            status: TaskGeneratorStatus.success,
            generatedPlan: result.value,
            clearError: true,
          ),
        );
      case FailureResult():
        emit(
          state.copyWith(
            status: TaskGeneratorStatus.error,
            errorMessage: _mapFailureMessage(result.failure),
            clearGeneratedPlan: true,
          ),
        );
    }
  }

  Future<void> _onRetryRequested(
    RetryRequested event,
    Emitter<TaskGeneratorState> emit,
  ) async {
    add(const GenerateRequested());
  }

  String _mapFailureMessage(Failure failure) {
    return failure.message;
  }
}

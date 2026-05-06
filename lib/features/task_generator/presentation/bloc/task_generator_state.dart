import 'package:equatable/equatable.dart';

import '../../domain/entities/generated_plan.dart';

enum TaskGeneratorStatus { initial, loading, success, error }

class TaskGeneratorState extends Equatable {
  const TaskGeneratorState({
    this.status = TaskGeneratorStatus.initial,
    this.brief = '',
    this.generatedPlan,
    this.errorMessage,
    this.inputWarning,
  });

  final TaskGeneratorStatus status;
  final String brief;
  final GeneratedPlan? generatedPlan;
  final String? errorMessage;
  final String? inputWarning;

  TaskGeneratorState copyWith({
    TaskGeneratorStatus? status,
    String? brief,
    GeneratedPlan? generatedPlan,
    String? errorMessage,
    String? inputWarning,
    bool clearGeneratedPlan = false,
    bool clearError = false,
    bool clearWarning = false,
  }) {
    return TaskGeneratorState(
      status: status ?? this.status,
      brief: brief ?? this.brief,
      generatedPlan: clearGeneratedPlan
          ? null
          : (generatedPlan ?? this.generatedPlan),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      inputWarning: clearWarning ? null : (inputWarning ?? this.inputWarning),
    );
  }

  @override
  List<Object?> get props => [
    status,
    brief,
    generatedPlan,
    errorMessage,
    inputWarning,
  ];
}

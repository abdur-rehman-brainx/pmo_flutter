import 'package:equatable/equatable.dart';

class TaskGeneratorEvent extends Equatable {
  const TaskGeneratorEvent();

  @override
  List<Object?> get props => [];
}

class BriefChanged extends TaskGeneratorEvent {
  const BriefChanged(this.brief);

  final String brief;

  @override
  List<Object?> get props => [brief];
}

class GenerateRequested extends TaskGeneratorEvent {
  const GenerateRequested();
}

class RetryRequested extends TaskGeneratorEvent {
  const RetryRequested();
}

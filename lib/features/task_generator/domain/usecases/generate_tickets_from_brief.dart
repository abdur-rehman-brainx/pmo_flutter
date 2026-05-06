import '../../../../core/utils/result.dart';
import '../entities/generated_plan.dart';
import '../repositories/task_generator_repository.dart';

class GenerateTicketsFromBrief {
  const GenerateTicketsFromBrief(this._repository);

  final TaskGeneratorRepository _repository;

  Future<Result<GeneratedPlan>> call(String brief) {
    return _repository.generateFromBrief(brief);
  }
}

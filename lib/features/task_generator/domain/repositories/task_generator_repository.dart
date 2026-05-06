import '../../../../core/utils/result.dart';
import '../entities/generated_plan.dart';

abstract class TaskGeneratorRepository {
  Future<Result<GeneratedPlan>> generateFromBrief(String brief);
}

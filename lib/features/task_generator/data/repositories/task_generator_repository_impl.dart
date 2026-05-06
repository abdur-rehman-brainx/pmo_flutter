import 'package:dio/dio.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/generated_plan.dart';
import '../../domain/repositories/task_generator_repository.dart';
import '../datasources/task_generator_remote_datasource.dart';
import '../models/generated_plan_model.dart';

class TaskGeneratorRepositoryImpl implements TaskGeneratorRepository {
  const TaskGeneratorRepositoryImpl(this._remoteDataSource);

  final TaskGeneratorRemoteDataSource _remoteDataSource;

  @override
  Future<Result<GeneratedPlan>> generateFromBrief(String brief) async {
    try {
      final rawContent = await _remoteDataSource.generateFromBrief(brief);
      final model = GeneratedPlanModel.fromRawContent(rawContent);
      return Success<GeneratedPlan>(model);
    } on DioException catch (e) {
      return FailureResult<GeneratedPlan>(_mapDioFailure(e));
    } on ConfigurationException catch (e) {
      return FailureResult<GeneratedPlan>(
        ConfigurationFailure(message: e.message),
      );
    } on ParseException catch (e) {
      return FailureResult<GeneratedPlan>(ParsingFailure(message: e.message));
    } on ApiException catch (e) {
      if (e.statusCode == 429) {
        return FailureResult<GeneratedPlan>(
          const RateLimitFailure(
            message: 'Rate limit reached. Please try again shortly.',
            code: 'rate_limit',
          ),
        );
      }
      return FailureResult<GeneratedPlan>(ServerFailure(message: e.message));
    } catch (_) {
      return const FailureResult<GeneratedPlan>(
        UnknownFailure(
          message: 'Something went wrong while generating tickets.',
        ),
      );
    }
  }

  Failure _mapDioFailure(DioException error) {
    if (error.response?.statusCode == 429) {
      return const RateLimitFailure(
        message: 'Rate limit reached. Please wait and retry.',
        code: 'rate_limit',
      );
    }

    if (error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.receiveTimeout ||
        error.type == DioExceptionType.sendTimeout) {
      return const NetworkFailure(
        message: 'Request timed out. Check your connection and retry.',
        code: 'timeout',
      );
    }

    if (error.type == DioExceptionType.badResponse) {
      final status = error.response?.statusCode;
      return ServerFailure(
        message: 'Server error${status != null ? ' ($status)' : ''}.',
        code: 'bad_response',
      );
    }

    if (error.type == DioExceptionType.connectionError) {
      return const NetworkFailure(
        message: 'Network error. Please verify internet connectivity.',
        code: 'network_error',
      );
    }

    return const UnknownFailure(message: 'Unexpected network failure.');
  }
}

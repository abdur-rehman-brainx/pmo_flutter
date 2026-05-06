import 'package:get_it/get_it.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../../features/task_generator/data/datasources/task_generator_remote_datasource.dart';
import '../../features/task_generator/data/repositories/task_generator_repository_impl.dart';
import '../../features/task_generator/domain/repositories/task_generator_repository.dart';
import '../../features/task_generator/domain/usecases/generate_tickets_from_brief.dart';
import '../../features/task_generator/presentation/bloc/task_generator_bloc.dart';
import '../network/dio_client.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  final apiKey = dotenv.env['OPENAI_API_KEY'] ?? '';

  sl.registerLazySingleton<DioClient>(() => DioClient(apiKey: apiKey));
  sl.registerLazySingleton<TaskGeneratorRemoteDataSource>(
    () => TaskGeneratorRemoteDataSourceImpl(
      dio: sl<DioClient>().instance,
      apiKey: apiKey,
    ),
  );
  sl.registerLazySingleton<TaskGeneratorRepository>(
    () => TaskGeneratorRepositoryImpl(sl<TaskGeneratorRemoteDataSource>()),
  );
  sl.registerLazySingleton<GenerateTicketsFromBrief>(
    () => GenerateTicketsFromBrief(sl<TaskGeneratorRepository>()),
  );
  sl.registerFactory<TaskGeneratorBloc>(
    () => TaskGeneratorBloc(sl<GenerateTicketsFromBrief>()),
  );
}

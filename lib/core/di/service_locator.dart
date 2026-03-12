import 'package:get_it/get_it.dart';

import '../../data/datasources/task_local_data_source.dart';
import '../../data/repositories/task_repository_impl.dart';
import '../../domain/repositories/task_repository.dart';
import '../../domain/usecases/add_task.dart';
import '../../domain/usecases/delete_task.dart';
import '../../domain/usecases/get_tasks.dart';
import '../../domain/usecases/toggle_task_status.dart';
import '../../presentation/viewmodels/task_view_model.dart';

final sl = GetIt.instance;

Future<void> setupLocator() async {
  // DataSource
  sl.registerLazySingleton<TaskLocalDataSource>(
    () => TaskLocalDataSourceImpl(),
  );

  // Repository
  sl.registerLazySingleton<TaskRepository>(
    () => TaskRepositoryImpl(sl()),
  );

  // UseCases
  sl.registerLazySingleton(() => GetTasks(sl()));
  sl.registerLazySingleton(() => AddTask(sl()));
  sl.registerLazySingleton(() => DeleteTask(sl()));
  sl.registerLazySingleton(() => ToggleTaskStatus(sl()));

  // ViewModel
  sl.registerFactory(
    () => TaskViewModel(
      getTasksUseCase: sl(),
      addTaskUseCase: sl(),
      deleteTaskUseCase: sl(),
      toggleTaskStatusUseCase: sl(),
    ),
  );
}
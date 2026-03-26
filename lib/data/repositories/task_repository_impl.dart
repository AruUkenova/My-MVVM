import '../../domain/entities/task_entity.dart';
import '../../domain/params/task_params.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasources/task_local_data_source.dart';
import '../models/task_model.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskLocalDataSource localDataSource;

  TaskRepositoryImpl(this.localDataSource);

  @override
  Future<List<TaskEntity>> getTasks() async {
    final models = await localDataSource.getTasks();
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<void> addTask(AddTaskParams params) async {
    final model = TaskModel.fromParams(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: params.title,
    );

    await localDataSource.addTask(model);
  }

  @override
  Future<void> deleteTask(DeleteTaskParams params) async {
    await localDataSource.deleteTask(params.id);
  }

  @override
  Future<void> toggleTaskStatus(ToggleTaskStatusParams params) async {
    await localDataSource.toggleTaskStatus(params.id);
  }
}
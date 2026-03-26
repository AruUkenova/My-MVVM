import '../entities/task_entity.dart';
import '../params/task_params.dart';

abstract class TaskRepository {
  Future<List<TaskEntity>> getTasks();
  Future<void> addTask(AddTaskParams params);
  Future<void> deleteTask(DeleteTaskParams params);
  Future<void> toggleTaskStatus(ToggleTaskStatusParams params);
}
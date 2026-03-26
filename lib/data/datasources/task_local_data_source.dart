import '../models/task_model.dart';

abstract class TaskLocalDataSource {
  Future<List<TaskModel>> getTasks();
  Future<void> addTask(TaskModel task);
  Future<void> deleteTask(String id);
  Future<void> toggleTaskStatus(String id);
}

class TaskLocalDataSourceImpl implements TaskLocalDataSource {
  final List<TaskModel> _tasks = [];

  @override
  Future<List<TaskModel>> getTasks() async {
    return List<TaskModel>.from(_tasks);
  }

  @override
  Future<void> addTask(TaskModel task) async {
    _tasks.add(task);
  }

  @override
  Future<void> deleteTask(String id) async {
    _tasks.removeWhere((task) => task.id == id);
  }

  @override
  Future<void> toggleTaskStatus(String id) async {
    final index = _tasks.indexWhere((task) => task.id == id);

    if (index != -1) {
      final oldTask = _tasks[index];
      _tasks[index] = TaskModel(
        id: oldTask.id,
        title: oldTask.title,
        isCompleted: !oldTask.isCompleted,
      );
    }
  }
}
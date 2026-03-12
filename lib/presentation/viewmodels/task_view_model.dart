import 'package:flutter/material.dart';
import '../../domain/entities/task_entity.dart';
import '../../domain/usecases/add_task.dart';
import '../../domain/usecases/delete_task.dart';
import '../../domain/usecases/get_tasks.dart';
import '../../domain/usecases/toggle_task_status.dart';

enum TaskFilter { all, completed, pending }

class TaskViewModel extends ChangeNotifier {
  final GetTasks getTasksUseCase;
  final AddTask addTaskUseCase;
  final DeleteTask deleteTaskUseCase;
  final ToggleTaskStatus toggleTaskStatusUseCase;

  TaskViewModel({
    required this.getTasksUseCase,
    required this.addTaskUseCase,
    required this.deleteTaskUseCase,
    required this.toggleTaskStatusUseCase,
  });

  List<TaskEntity> _tasks = [];
  List<TaskEntity> get tasks {
    switch (_filter) {
      case TaskFilter.completed:
        return _tasks.where((e) => e.isCompleted).toList();
      case TaskFilter.pending:
        return _tasks.where((e) => !e.isCompleted).toList();
      case TaskFilter.all:
        return _tasks;
    }
  }

  TaskFilter _filter = TaskFilter.all;
  TaskFilter get filter => _filter;

  Future<void> loadTasks() async {
    _tasks = await getTasksUseCase();
    notifyListeners();
  }

  Future<void> addTask(String title) async {
    if (title.trim().isEmpty) return;

    final task = TaskEntity(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      isCompleted: false,
    );

    await addTaskUseCase(task);
    await loadTasks();
  }

  Future<void> deleteTask(String id) async {
    await deleteTaskUseCase(id);
    await loadTasks();
  }

  Future<void> toggleTaskStatus(String id) async {
    await toggleTaskStatusUseCase(id);
    await loadTasks();
  }

  void changeFilter(TaskFilter newFilter) {
    _filter = newFilter;
    notifyListeners();
  }
}
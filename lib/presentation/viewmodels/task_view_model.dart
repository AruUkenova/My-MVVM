import 'package:flutter/material.dart';
import '../../domain/entities/task_entity.dart';
import '../../domain/params/task_params.dart';
import '../../domain/usecases/add_task.dart';
import '../../domain/usecases/delete_task.dart';
import '../../domain/usecases/get_tasks.dart';
import '../../domain/usecases/toggle_task_status.dart';

enum TaskFilter { all, completed, pending }

class TaskViewModel extends ChangeNotifier {
  final GetTasksUseCase getTasksUseCase;
  final AddTaskUseCase addTaskUseCase;
  final DeleteTaskUseCase deleteTaskUseCase;
  final ToggleTaskStatusUseCase toggleTaskStatusUseCase;

  TaskViewModel({
    required this.getTasksUseCase,
    required this.addTaskUseCase,
    required this.deleteTaskUseCase,
    required this.toggleTaskStatusUseCase,
  });

  List<TaskEntity> _tasks = [];
  TaskFilter _filter = TaskFilter.all;

  TaskFilter get filter => _filter;

  List<TaskEntity> get tasks {
    switch (_filter) {
      case TaskFilter.completed:
        return _tasks.where((task) => task.isCompleted).toList();
      case TaskFilter.pending:
        return _tasks.where((task) => !task.isCompleted).toList();
      case TaskFilter.all:
        return _tasks;
    }
  }

  Future<void> loadTasks() async {
    _tasks = await getTasksUseCase();
    notifyListeners();
  }

  Future<void> addTask(String title) async {
    if (title.trim().isEmpty) return;

    await addTaskUseCase(
      AddTaskParams(title: title.trim()),
    );

    await loadTasks();
  }

  Future<void> deleteTask(String id) async {
    await deleteTaskUseCase(
      DeleteTaskParams(id: id),
    );

    await loadTasks();
  }

  Future<void> toggleTaskStatus(String id) async {
    await toggleTaskStatusUseCase(
      ToggleTaskStatusParams(id: id),
    );

    await loadTasks();
  }

  void changeFilter(TaskFilter newFilter) {
    _filter = newFilter;
    notifyListeners();
  }
}
import '../repositories/task_repository.dart';

class ToggleTaskStatus {
  final TaskRepository repository;

  ToggleTaskStatus(this.repository);

  Future<void> call(String id) async {
    await repository.toggleTaskStatus(id);
  }
}
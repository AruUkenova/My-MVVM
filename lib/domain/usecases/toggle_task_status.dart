import '../params/task_params.dart';
import '../repositories/task_repository.dart';

class ToggleTaskStatusUseCase {
  final TaskRepository repository;

  ToggleTaskStatusUseCase(this.repository);

  Future<void> call(ToggleTaskStatusParams params) async {
    await repository.toggleTaskStatus(params);
  }
}
import '../params/task_params.dart';
import '../repositories/task_repository.dart';

class DeleteTaskUseCase {
  final TaskRepository repository;

  DeleteTaskUseCase(this.repository);

  Future<void> call(DeleteTaskParams params) async {
    await repository.deleteTask(params);
  }
}
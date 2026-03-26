import '../params/task_params.dart';
import '../repositories/task_repository.dart';

class AddTaskUseCase {
  final TaskRepository repository;

  AddTaskUseCase(this.repository);

  Future<void> call(AddTaskParams params) async {
    await repository.addTask(params);
  }
}
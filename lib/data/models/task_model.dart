import '../../domain/entities/task_entity.dart';

class TaskModel {
  final String id;
  final String title;
  final bool isCompleted;

  const TaskModel({
    required this.id,
    required this.title,
    required this.isCompleted,
  });

  TaskEntity toEntity() {
    return TaskEntity(
      id: id,
      title: title,
      isCompleted: isCompleted,
    );
  }

  factory TaskModel.fromEntity(TaskEntity entity) {
    return TaskModel(
      id: entity.id,
      title: entity.title,
      isCompleted: entity.isCompleted,
    );
  }

  factory TaskModel.fromParams({
    required String id,
    required String title,
  }) {
    return TaskModel(
      id: id,
      title: title,
      isCompleted: false,
    );
  }
}
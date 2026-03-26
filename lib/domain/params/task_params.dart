class AddTaskParams {
  final String title;

  const AddTaskParams({
    required this.title,
  });
}

class DeleteTaskParams {
  final String id;

  const DeleteTaskParams({
    required this.id,
  });
}

class ToggleTaskStatusParams {
  final String id;

  const ToggleTaskStatusParams({
    required this.id,
  });
}
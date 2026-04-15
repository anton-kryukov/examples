import 'package:kanban_web/features/kanban/domain/model/kanban_task.dart';

class KanbanColumn {
  final int parentId;
  final String title;
  final List<KanbanTask> tasks;

  const KanbanColumn({
    required this.parentId,
    required this.title,
    required this.tasks,
  });

  KanbanColumn copyWith({
    int? parentId,
    String? title,
    List<KanbanTask>? tasks,
  }) {
    return KanbanColumn(
      parentId: parentId ?? this.parentId,
      title: title ?? this.title,
      tasks: tasks ?? this.tasks,
    );
  }
}

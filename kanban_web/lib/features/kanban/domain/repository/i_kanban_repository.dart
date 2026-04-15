import 'package:kanban_web/features/kanban/domain/model/kanban_task.dart';

abstract interface class IKanbanRepository {
  Future<List<KanbanTask>> loadTasks();

  Future<void> saveTaskPosition({
    required int indicatorToMoId,
    required int parentId,
    required int order,
  });
}

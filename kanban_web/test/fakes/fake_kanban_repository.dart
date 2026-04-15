import 'dart:async';

import 'package:kanban_web/features/kanban/domain/model/kanban_task.dart';
import 'package:kanban_web/features/kanban/domain/repository/i_kanban_repository.dart';

class FakeKanbanRepository implements IKanbanRepository {
  List<KanbanTask> tasks = const [];
  final List<(int indicatorToMoId, int parentId, int order)> saveRequests = [];
  final List<Completer<void>> pendingSaveCompleters = <Completer<void>>[];
  bool shouldThrowOnLoad = false;
  bool shouldThrowOnSave = false;

  @override
  Future<List<KanbanTask>> loadTasks() async {
    if (shouldThrowOnLoad) {
      throw Exception('load failed');
    }

    return tasks;
  }

  @override
  Future<void> saveTaskPosition({
    required int indicatorToMoId,
    required int parentId,
    required int order,
  }) async {
    final completer = pendingSaveCompleters.isNotEmpty
        ? pendingSaveCompleters.removeAt(0)
        : null;
    if (completer != null) {
      await completer.future;
    }

    if (shouldThrowOnSave) {
      throw Exception('save failed');
    }

    saveRequests.add((indicatorToMoId, parentId, order));
  }
}

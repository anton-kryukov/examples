import 'dart:async';
import 'dart:collection';

import 'package:kanban_web/features/kanban/domain/model/kanban_column.dart';
import 'package:kanban_web/features/kanban/domain/model/kanban_task.dart';
import 'package:kanban_web/features/kanban/domain/repository/i_kanban_repository.dart';
import 'package:kanban_web/features/kanban/ui/cubit/kanban_state.dart';
import 'package:kanban_web/generated/l10n.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class KanbanCubit extends Cubit<KanbanState> {
  KanbanCubit({required this.kanbanRepository}) : super(const KanbanState());

  final IKanbanRepository kanbanRepository;
  final Queue<_QueuedTaskMove> _pendingMoves = Queue<_QueuedTaskMove>();
  List<KanbanColumn> _persistedColumns = const [];
  bool _isProcessingQueue = false;

  Future<void> loadBoard() async {
    emit(state.clearedMessages().copyWith(isLoading: true));

    try {
      final tasks = await kanbanRepository.loadTasks();
      emit(
        state.clearedErrorMessage().copyWith(
          isLoading: false,
          columns: _persistedColumns = _buildColumns(tasks),
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: Strings.current.kanban_board_load_failed,
        ),
      );
    }
  }

  Future<void> moveTask({
    required int taskId,
    required int targetParentId,
    required int targetIndex,
  }) async {
    if (taskId == targetParentId) {
      emit(
        state.clearedInfoMessage().copyWith(
          errorMessage: Strings.current.kanban_folder_move_into_itself,
        ),
      );
      return;
    }

    final sourceColumns = state.columns;
    if (sourceColumns.isEmpty) return;

    final nextColumns = _moveTaskInMemory(
      columns: sourceColumns,
      taskId: taskId,
      targetParentId: targetParentId,
      targetIndex: targetIndex,
    );

    if (nextColumns == null) return;

    final movedTask = nextColumns
        .expand((column) => column.tasks)
        .firstWhere((task) => task.indicatorToMoId == taskId);

    _pendingMoves.add(
      _QueuedTaskMove(
        taskId: taskId,
        targetParentId: targetParentId,
        targetIndex: targetIndex,
        parentId: movedTask.parentId,
        order: movedTask.order,
      ),
    );

    emit(
      state.clearedMessages().copyWith(columns: nextColumns, isSaving: true),
    );

    unawaited(_processPendingMoves());
  }

  void clearMessages() {
    emit(state.clearedMessages());
  }

  List<KanbanColumn> _buildColumns(List<KanbanTask> tasks) {
    final tasksByParent = SplayTreeMap<int, List<KanbanTask>>();
    final titlesById = <int, String>{
      for (final task in tasks) task.indicatorToMoId: task.name,
    };

    for (final task in tasks) {
      tasksByParent.putIfAbsent(task.parentId, () => []).add(task);
    }

    return tasksByParent.entries
        .map((entry) {
          final sortedTasks = [...entry.value]
            ..sort((left, right) {
              final orderCompare = left.order.compareTo(right.order);
              if (orderCompare != 0) return orderCompare;
              return left.name.compareTo(right.name);
            });

          return KanbanColumn(
            parentId: entry.key,
            title:
                titlesById[entry.key] ??
                Strings.current.kanban_folder_title(entry.key),
            tasks: _normalizeOrders(sortedTasks),
          );
        })
        .toList(growable: false);
  }

  List<KanbanColumn>? _moveTaskInMemory({
    required List<KanbanColumn> columns,
    required int taskId,
    required int targetParentId,
    required int targetIndex,
  }) {
    KanbanTask? movingTask;
    int? sourceParentId;

    final editableColumns = columns
        .map((column) => column.copyWith(tasks: [...column.tasks]))
        .toList(growable: false);

    for (final column in editableColumns) {
      final taskIndex = column.tasks.indexWhere(
        (task) => task.indicatorToMoId == taskId,
      );
      if (taskIndex == -1) continue;

      movingTask = column.tasks.removeAt(taskIndex);
      sourceParentId = column.parentId;
      final normalizedSourceTasks = _normalizeOrders(column.tasks);
      column.tasks
        ..clear()
        ..addAll(normalizedSourceTasks);
      break;
    }

    if (movingTask == null) return null;

    final targetColumn = editableColumns.firstWhere(
      (column) => column.parentId == targetParentId,
    );

    var safeIndex = targetIndex;
    if (sourceParentId == targetParentId) {
      final sourceIndexBeforeRemoval = columns
          .firstWhere((column) => column.parentId == sourceParentId)
          .tasks
          .indexWhere((task) => task.indicatorToMoId == taskId);
      if (sourceIndexBeforeRemoval < targetIndex) {
        safeIndex = targetIndex - 1;
      }
    }
    safeIndex = safeIndex.clamp(0, targetColumn.tasks.length);

    final insertedTask = movingTask.copyWith(parentId: targetParentId);
    targetColumn.tasks.insert(safeIndex, insertedTask);
    final normalizedTargetTasks = _normalizeOrders(targetColumn.tasks);
    targetColumn.tasks
      ..clear()
      ..addAll(normalizedTargetTasks);

    return editableColumns
        .map(
          (column) => column.copyWith(tasks: List.unmodifiable(column.tasks)),
        )
        .toList(growable: false);
  }

  List<KanbanTask> _normalizeOrders(List<KanbanTask> tasks) {
    return tasks
        .asMap()
        .entries
        .map((entry) => entry.value.copyWith(order: entry.key + 1))
        .toList(growable: false);
  }

  Future<void> _processPendingMoves() async {
    if (_isProcessingQueue) return;

    _isProcessingQueue = true;

    try {
      while (_pendingMoves.isNotEmpty) {
        final move = _pendingMoves.first;

        try {
          await kanbanRepository.saveTaskPosition(
            indicatorToMoId: move.taskId,
            parentId: move.parentId,
            order: move.order,
          );

          _pendingMoves.removeFirst();
          _persistedColumns =
              _moveTaskInMemory(
                columns: _persistedColumns,
                taskId: move.taskId,
                targetParentId: move.targetParentId,
                targetIndex: move.targetIndex,
              ) ??
              _persistedColumns;
        } catch (_) {
          _pendingMoves.clear();
          emit(
            state.clearedInfoMessage().copyWith(
              columns: _persistedColumns,
              isSaving: false,
              errorMessage: Strings.current.kanban_move_save_failed,
            ),
          );
          return;
        }
      }

      emit(
        state.copyWith(
          isSaving: false,
          infoMessage: Strings.current.kanban_changes_saved,
        ),
      );
    } finally {
      _isProcessingQueue = false;
    }
  }
}

class _QueuedTaskMove {
  const _QueuedTaskMove({
    required this.taskId,
    required this.targetParentId,
    required this.targetIndex,
    required this.parentId,
    required this.order,
  });

  final int taskId;
  final int targetParentId;
  final int targetIndex;
  final int parentId;
  final int order;
}

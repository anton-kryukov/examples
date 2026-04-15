import 'package:kanban_web/features/kanban/domain/model/kanban_task.dart';
import 'package:kanban_web/features/kanban/ui/components/insertion_indicator.dart';
import 'package:kanban_web/features/kanban/ui/components/kanban_drag_task_payload.dart';
import 'package:kanban_web/features/kanban/ui/components/kanban_task_card.dart';
import 'package:kanban_web/features/kanban/ui/components/task_draggable.dart';
import 'package:kanban_web/features/kanban/ui/cubit/kanban_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class KanbanColumnTaskList extends StatefulWidget {
  const KanbanColumnTaskList({
    super.key,
    required this.parentId,
    required this.tasks,
    this.firstTaskKey,
    this.lastTaskKey,
  });

  final int parentId;
  final List<KanbanTask> tasks;
  final GlobalKey? firstTaskKey;
  final GlobalKey? lastTaskKey;

  @override
  State<KanbanColumnTaskList> createState() => _KanbanColumnTaskListState();
}

class _KanbanColumnTaskListState extends State<KanbanColumnTaskList> {
  int? _activeInsertionIndex;

  @override
  Widget build(BuildContext context) {
    return DragTarget<KanbanDragTaskPayload>(
      hitTestBehavior: HitTestBehavior.translucent,
      onWillAcceptWithDetails: (details) {
        if (!_isBottomEmptyArea(details.offset)) {
          return false;
        }

        _setInsertionIndex(widget.tasks.length);
        return true;
      },
      onMove: (details) {
        if (_isBottomEmptyArea(details.offset)) {
          _setInsertionIndex(widget.tasks.length);
        } else if (_activeInsertionIndex == widget.tasks.length) {
          _setInsertionIndex(null);
        }
      },
      onLeave: (_) {
        if (_activeInsertionIndex == widget.tasks.length) {
          _setInsertionIndex(null);
        }
      },
      onAcceptWithDetails: (details) {
        _setInsertionIndex(null);
        context.read<KanbanCubit>().moveTask(
          taskId: details.data.taskId,
          targetParentId: widget.parentId,
          targetIndex: widget.tasks.length,
        );
      },
      builder: (context, candidateData, rejectedData) {
        return ListView.builder(
          itemCount: widget.tasks.length + 1,
          itemBuilder: (context, index) {
            final hasTask = index < widget.tasks.length;

            return Column(
              children: [
                _GapInsertionTarget(
                  parentId: widget.parentId,
                  insertionIndex: index,
                  isVisible: _activeInsertionIndex == index,
                  onInsertionIndexChanged: _setInsertionIndex,
                ),
                if (hasTask)
                  Container(
                    key: _taskKeyForIndex(index),
                    // padding: const EdgeInsets.only(bottom: 1),
                    child: _TaskInsertionSurface(
                      task: widget.tasks[index],
                      parentId: widget.parentId,
                      taskIndex: index,
                      onInsertionIndexChanged: _setInsertionIndex,
                    ),
                  ),
              ],
            );
          },
        );
      },
    );
  }

  void _setInsertionIndex(int? index) {
    if (_activeInsertionIndex == index) return;
    setState(() => _activeInsertionIndex = index);
  }

  GlobalKey? _taskKeyForIndex(int index) {
    if (widget.tasks.isEmpty) {
      return null;
    }

    if (index == 0) {
      return widget.firstTaskKey;
    }

    if (index == widget.tasks.length - 1) {
      return widget.lastTaskKey;
    }

    return null;
  }

  bool _isBottomEmptyArea(Offset globalOffset) {
    if (widget.tasks.isEmpty) {
      return true;
    }

    final lastTaskRect = _globalRectFor(widget.lastTaskKey);
    if (lastTaskRect == null) {
      return true;
    }

    return globalOffset.dy > lastTaskRect.bottom;
  }

  Rect? _globalRectFor(GlobalKey? key) {
    final renderBox = key?.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox == null || !renderBox.hasSize) {
      return null;
    }

    final topLeft = renderBox.localToGlobal(Offset.zero);
    final bottomRight = renderBox.localToGlobal(
      renderBox.size.bottomRight(Offset.zero),
    );

    return Rect.fromPoints(topLeft, bottomRight);
  }
}

class _TaskInsertionSurface extends StatefulWidget {
  const _TaskInsertionSurface({
    required this.task,
    required this.parentId,
    required this.taskIndex,
    required this.onInsertionIndexChanged,
  });

  final KanbanTask task;
  final int parentId;
  final int taskIndex;
  final ValueChanged<int?> onInsertionIndexChanged;

  @override
  State<_TaskInsertionSurface> createState() => _TaskInsertionSurfaceState();
}

class _TaskInsertionSurfaceState extends State<_TaskInsertionSurface> {
  KanbanTask get task => widget.task;
  int get parentId => widget.parentId;
  int get taskIndex => widget.taskIndex;
  ValueChanged<int?> get onInsertionIndexChanged =>
      widget.onInsertionIndexChanged;
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      opaque: true,
      onEnter: (_) => setState(() => _isHovered = true),
      onHover: (_) {
        if (_isHovered) return;
        setState(() => _isHovered = true);
      },
      onExit: (_) => setState(() => _isHovered = false),
      child: DragTarget<KanbanDragTaskPayload>(
        onWillAcceptWithDetails: (details) {
          if (details.data.taskId == task.indicatorToMoId) {
            return false;
          }

          _updateInsertionIndex(details.offset);
          return true;
        },
        onMove: (details) => _updateInsertionIndex(details.offset),
        onLeave: (_) => onInsertionIndexChanged(null),
        onAcceptWithDetails: (details) {
          final targetIndex = _resolveInsertionIndex(details.offset);

          onInsertionIndexChanged(null);
          context.read<KanbanCubit>().moveTask(
            taskId: details.data.taskId,
            targetParentId: parentId,
            targetIndex: targetIndex,
          );
        },
        builder: (context, candidateData, rejectedData) {
          return TaskDraggable(
            task: task,
            isHovered: _isHovered,
            onDragFinished: () => onInsertionIndexChanged(null),
            child: KanbanTaskCard(task: task),
          );
        },
      ),
    );
  }

  void _updateInsertionIndex(Offset globalOffset) {
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final localOffset = renderBox.globalToLocal(globalOffset);
    final midpoint = renderBox.size.height / 2;
    onInsertionIndexChanged(
      localOffset.dy < midpoint ? taskIndex : taskIndex + 1,
    );
  }

  int _resolveInsertionIndex(Offset globalOffset) {
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) {
      return taskIndex + 1;
    }

    final localOffset = renderBox.globalToLocal(globalOffset);
    final midpoint = renderBox.size.height / 2;
    return localOffset.dy < midpoint ? taskIndex : taskIndex + 1;
  }
}

class _GapInsertionTarget extends StatelessWidget {
  const _GapInsertionTarget({
    required this.parentId,
    required this.insertionIndex,
    required this.isVisible,
    required this.onInsertionIndexChanged,
  });

  final int parentId;
  final int insertionIndex;
  final bool isVisible;
  final ValueChanged<int?> onInsertionIndexChanged;

  @override
  Widget build(BuildContext context) {
    return DragTarget<KanbanDragTaskPayload>(
      onWillAcceptWithDetails: (_) {
        onInsertionIndexChanged(insertionIndex);
        return true;
      },
      onMove: (_) => onInsertionIndexChanged(insertionIndex),
      onLeave: (_) => onInsertionIndexChanged(null),
      onAcceptWithDetails: (details) {
        onInsertionIndexChanged(null);
        context.read<KanbanCubit>().moveTask(
          taskId: details.data.taskId,
          targetParentId: parentId,
          targetIndex: insertionIndex,
        );
      },
      builder: (context, candidateData, rejectedData) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: InsertionIndicator(
            isVisible: isVisible || candidateData.isNotEmpty,
          ),
        );
      },
    );
  }
}

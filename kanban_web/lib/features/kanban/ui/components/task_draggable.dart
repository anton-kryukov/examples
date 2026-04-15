import 'package:kanban_web/core/theme/app_colors.dart';
import 'package:kanban_web/features/kanban/domain/model/kanban_task.dart';
import 'package:kanban_web/features/kanban/ui/components/kanban_drag_task_payload.dart';
import 'package:kanban_web/features/kanban/ui/components/kanban_task_card.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class TaskDraggable extends StatefulWidget {
  const TaskDraggable({
    super.key,
    required this.task,
    required this.child,
    this.isHovered = false,
    this.onDragFinished,
  });

  final KanbanTask task;
  final Widget child;
  final bool isHovered;
  final VoidCallback? onDragFinished;

  @override
  State<TaskDraggable> createState() => _TaskDraggableState();
}

class _TaskDraggableState extends State<TaskDraggable> {
  bool _isDragging = false;

  @override
  Widget build(BuildContext context) {
    final task = widget.task;
    final dragPayload = KanbanDragTaskPayload(taskId: task.indicatorToMoId);
    final feedback = Material(
      color: AppColors.transparent,
      child: SizedBox(width: 288, child: KanbanTaskCard(task: task)),
    );

    if (_shouldUseImmediateDrag) {
      return KanbanTaskCard(
        task: task,
        isDragging: _isDragging,
        dragHandle: KanbanTaskDragHandle(
          isVisible: widget.isHovered && !_isDragging,
          child: Draggable<KanbanDragTaskPayload>(
            data: dragPayload,
            feedback: feedback,
            onDragStarted: () => setState(() => _isDragging = true),
            onDragEnd: (_) {
              setState(() => _isDragging = false);
              widget.onDragFinished?.call();
            },
            onDraggableCanceled: (velocity, offset) {
              setState(() => _isDragging = false);
              widget.onDragFinished?.call();
            },
            onDragCompleted: () {
              setState(() => _isDragging = false);
              widget.onDragFinished?.call();
            },
            childWhenDragging: _buildHandleIcon(
              cursor: SystemMouseCursors.grabbing,
            ),
            child: _buildHandleIcon(cursor: SystemMouseCursors.grab),
          ),
        ),
      );
    }

    return LongPressDraggable<KanbanDragTaskPayload>(
      data: dragPayload,
      feedback: feedback,
      onDragStarted: () => setState(() => _isDragging = true),
      onDragEnd: (_) {
        setState(() => _isDragging = false);
        widget.onDragFinished?.call();
      },
      onDraggableCanceled: (velocity, offset) {
        setState(() => _isDragging = false);
        widget.onDragFinished?.call();
      },
      onDragCompleted: () {
        setState(() => _isDragging = false);
        widget.onDragFinished?.call();
      },
      childWhenDragging: KanbanTaskCard(task: task, isDragging: true),
      child: KanbanTaskCard(task: task, isDragging: _isDragging),
    );
  }

  Widget _buildHandleIcon({required MouseCursor cursor}) {
    return MouseRegion(
      cursor: cursor,
      child: const Padding(
        padding: EdgeInsets.all(8),
        child: Icon(
          Icons.drag_indicator_rounded,
          size: 18,
          color: AppColors.cyan,
        ),
      ),
    );
  }

  bool get _shouldUseImmediateDrag {
    if (kIsWeb) return true;

    return switch (defaultTargetPlatform) {
      TargetPlatform.macOS ||
      TargetPlatform.windows ||
      TargetPlatform.linux => true,
      TargetPlatform.android ||
      TargetPlatform.iOS ||
      TargetPlatform.fuchsia => false,
    };
  }
}

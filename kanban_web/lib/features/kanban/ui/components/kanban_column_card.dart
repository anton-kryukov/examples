import 'package:kanban_web/core/theme/app_colors.dart';
import 'package:kanban_web/features/kanban/domain/model/kanban_column.dart';
import 'package:kanban_web/features/kanban/ui/components/insertion_indicator.dart';
import 'package:kanban_web/features/kanban/ui/components/kanban_column_task_list.dart';
import 'package:kanban_web/features/kanban/ui/components/kanban_drag_task_payload.dart';
import 'package:kanban_web/features/kanban/ui/cubit/kanban_cubit.dart';
import 'package:kanban_web/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class KanbanColumnCard extends StatefulWidget {
  const KanbanColumnCard({super.key, required this.column});

  final KanbanColumn column;

  @override
  State<KanbanColumnCard> createState() => _KanbanColumnCardState();
}

class _KanbanColumnCardState extends State<KanbanColumnCard> {
  final GlobalKey _taskListKey = GlobalKey();
  final GlobalKey _firstTaskKey = GlobalKey();
  final GlobalKey _lastTaskKey = GlobalKey();
  int? _columnHoverInsertionIndex;

  @override
  Widget build(BuildContext context) {
    final column = widget.column;
    final strings = Strings.of(context);

    return DragTarget<KanbanDragTaskPayload>(
      onWillAcceptWithDetails: (details) {
        final insertionIndex = _resolveColumnInsertionIndex(details.offset);
        _setColumnHoverInsertionIndex(insertionIndex);
        return insertionIndex != null;
      },
      onMove: (details) => _setColumnHoverInsertionIndex(
        _resolveColumnInsertionIndex(details.offset),
      ),
      onLeave: (_) => _setColumnHoverInsertionIndex(null),
      onAcceptWithDetails: (details) {
        final insertionIndex =
            _resolveColumnInsertionIndex(details.offset) ?? column.tasks.length;
        _setColumnHoverInsertionIndex(null);
        context.read<KanbanCubit>().moveTask(
          taskId: details.data.taskId,
          targetParentId: column.parentId,
          targetIndex: insertionIndex,
        );
      },
      builder: (context, candidateData, rejectedData) {
        return Container(
          width: 320,
          decoration: BoxDecoration(
            color: AppColors.columnBackground,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: AppColors.cyan.withValues(alpha: 0.28)),
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.columnGradientStart,
                AppColors.columnGradientEnd,
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.cyan.withValues(alpha: 0.09),
                blurRadius: 22,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: AppColors.columnHeaderBackground,
                    border: Border.all(
                      color: AppColors.columnHeaderBorder.withValues(
                        alpha: 0.85,
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.cyan,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.cyan.withValues(alpha: 0.45),
                              blurRadius: 10,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              column.title,
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.titleTextSoft,
                                  ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        strings.kanban_tasks_count(column.tasks.length),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.secondaryText,
                          letterSpacing: 0.2,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                // InsertionIndicator(isVisible: _columnHoverInsertionIndex == 0),
                Expanded(
                  child: KanbanColumnTaskList(
                    key: _taskListKey,
                    parentId: column.parentId,
                    tasks: column.tasks,
                    firstTaskKey: _firstTaskKey,
                    lastTaskKey: _lastTaskKey,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: InsertionIndicator(
                    isVisible: false,
                    // _columnHoverInsertionIndex == column.tasks.length,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  int? _resolveColumnInsertionIndex(Offset globalOffset) {
    if (widget.column.tasks.isEmpty) {
      return 0;
    }

    final firstTaskRect = _globalRectFor(_firstTaskKey);
    if (firstTaskRect != null && globalOffset.dy < firstTaskRect.top) {
      return 0;
    }

    final lastTaskRect = _globalRectFor(_lastTaskKey);
    if (lastTaskRect != null && globalOffset.dy > lastTaskRect.bottom) {
      return widget.column.tasks.length;
    }

    final listRect = _globalRectFor(_taskListKey);
    if (listRect == null) {
      return widget.column.tasks.length;
    }

    if (globalOffset.dy < listRect.top) {
      return 0;
    }

    if (globalOffset.dy > listRect.bottom) {
      return widget.column.tasks.length;
    }

    return null;
  }

  Rect? _globalRectFor(GlobalKey key) {
    final renderBox = key.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox == null || !renderBox.hasSize) {
      return null;
    }

    final topLeft = renderBox.localToGlobal(Offset.zero);
    final bottomRight = renderBox.localToGlobal(
      renderBox.size.bottomRight(Offset.zero),
    );

    return Rect.fromPoints(topLeft, bottomRight);
  }

  void _setColumnHoverInsertionIndex(int? value) {
    if (_columnHoverInsertionIndex == value) return;
    setState(() => _columnHoverInsertionIndex = value);
  }
}

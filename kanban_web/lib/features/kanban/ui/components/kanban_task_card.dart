import 'package:kanban_web/core/theme/app_colors.dart';
import 'package:kanban_web/features/kanban/domain/model/kanban_task.dart';
import 'package:flutter/material.dart';

class KanbanTaskCard extends StatelessWidget {
  const KanbanTaskCard({
    super.key,
    required this.task,
    this.isDragging = false,
    this.dragHandle,
  });

  final KanbanTask task;
  final bool isDragging;
  final Widget? dragHandle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 160),
      opacity: isDragging ? 0.35 : 1,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.taskBackground,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: AppColors.taskBorder.withValues(alpha: 0.92),
          ),
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.taskGradientStart, AppColors.taskGradientEnd],
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withValues(alpha: 0.22),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          task.name,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: AppColors.titleText,
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],
                    ),
                  ),
                  if (dragHandle != null) ...[
                    const SizedBox(width: 10),
                    dragHandle!,
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class KanbanTaskDragHandle extends StatelessWidget {
  const KanbanTaskDragHandle({
    super.key,
    required this.isVisible,
    required this.child,
  });

  final bool isVisible;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 140),
      opacity: isVisible ? 1 : 0,
      child: AnimatedScale(
        duration: const Duration(milliseconds: 140),
        scale: isVisible ? 1 : 0.92,
        child: IgnorePointer(
          ignoring: !isVisible,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: AppColors.dragHandleBackground,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.cyan.withValues(alpha: 0.34)),
              boxShadow: [
                BoxShadow(
                  color: AppColors.cyan.withValues(alpha: 0.08),
                  blurRadius: 14,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

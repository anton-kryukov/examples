import 'package:kanban_web/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class InsertionIndicator extends StatelessWidget {
  const InsertionIndicator({super.key, required this.isVisible});

  final bool isVisible;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 120),
        opacity: isVisible ? 1 : 0,
        child: Container(
          height: 12,
          decoration: BoxDecoration(
            color: AppColors.cyan.withValues(alpha: 0.18),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: AppColors.cyan.withValues(alpha: 0.92)),
            boxShadow: [
              BoxShadow(
                color: AppColors.cyan.withValues(alpha: 0.16),
                blurRadius: 14,
                spreadRadius: 1,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

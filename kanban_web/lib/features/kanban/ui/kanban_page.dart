import 'package:kanban_web/core/di/service_locator.dart';
import 'package:kanban_web/features/kanban/domain/repository/i_kanban_repository.dart';
import 'package:kanban_web/features/kanban/ui/kanban_view.dart';
import 'package:kanban_web/features/kanban/ui/cubit/kanban_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class KanbanPage extends StatelessWidget {
  const KanbanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          KanbanCubit(kanbanRepository: getIt<IKanbanRepository>())
            ..loadBoard(),
      child: const KanbanView(),
    );
  }
}

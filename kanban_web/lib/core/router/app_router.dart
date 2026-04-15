import 'package:kanban_web/core/router/route_names.dart';
import 'package:kanban_web/features/kanban/kanban.dart';

import 'package:kanban_web/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  AppRouter({this.initialLocation = AppRoutes.kanban});

  final String initialLocation;

  late final GoRouter router = GoRouter(
    initialLocation: initialLocation,
    routes: [
      GoRoute(
        path: AppRoutes.kanban,
        builder: (context, state) => const KanbanPage(),
      ),
    ],
    errorBuilder: (context, state) {
      final strings = Strings.of(context);
      return Scaffold(
        appBar: AppBar(title: Text(strings.navigation_error)),
        body: Center(
          child: Text(state.error?.toString() ?? strings.page_not_found),
        ),
      );
    },
  );
}

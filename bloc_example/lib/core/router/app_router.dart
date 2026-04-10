import 'package:bloc_example/core/di/service_locator.dart';
import 'package:bloc_example/core/router/route_names.dart';
import 'package:bloc_example/features/details/ui/company_details_page.dart';
import 'package:bloc_example/features/search/search.dart';

import 'package:bloc_example/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  late final GoRouter router = GoRouter(
    initialLocation: AppRoutes.companies,
    routes: [
      GoRoute(
        path: AppRoutes.companies,
        builder: (context, state) {
          return BlocProvider(
            create: (_) =>
                SearchCubit(dadataRepository: getIt<IDadataRepository>()),
            child: const CompaniesPage(),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.companyDetails,
        builder: (context, state) {
          final companyId = state.pathParameters['id']!;
          final company = state.extra as Company?;

          return CompanyDetailsPage(companyId: companyId, company: company);
        },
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

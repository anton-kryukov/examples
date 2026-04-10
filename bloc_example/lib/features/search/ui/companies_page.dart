import 'package:bloc_example/core/router/route_names.dart';
import 'package:bloc_example/features/search/ui/cubit/search_cubit.dart';
import 'package:bloc_example/features/search/ui/cubit/search_state.dart';
import 'package:bloc_example/features/search/ui/search_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CompaniesPage extends StatelessWidget {
  const CompaniesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SearchCubit, SearchState>(
      listenWhen: (previous, current) => current.maybeMap(
        success: (state) => state.selectedCompany != null,
        orElse: () => false,
      ),
      listener: (context, state) {
        state.maybeMap(
          success: (loadedState) {
            final company = loadedState.selectedCompany;

            if (company == null) return;

            context.read<SearchCubit>().clearNavigation();

            context.push(
              AppRoutes.companyDetailsLocation('${company.inn}:${company.kpp}'),
              extra: company,
            );
          },
          orElse: () {},
        );
      },
      child: const SearchView(),
    );
  }
}

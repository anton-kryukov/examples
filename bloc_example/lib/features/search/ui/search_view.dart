import 'package:bloc_example/features/search/ui/components/company_card.dart';
import 'package:bloc_example/features/search/ui/components/text_result_view.dart';
import 'package:bloc_example/features/search/ui/cubit/search_cubit.dart';
import 'package:bloc_example/features/search/ui/cubit/search_state.dart';
import 'package:bloc_example/generated/l10n.dart';
import 'package:bloc_example/features/search/ui/components/search_input.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = Strings.of(context);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(
          strings.search_title,
          style: theme.textTheme.titleLarge?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SafeArea(
        child: Builder(
          builder: (context) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Column(
                children: [
                  SearchInput(
                    margin: const EdgeInsets.all(16),
                    onSubmitted: (inn) =>
                        context.read<SearchCubit>().searchCompanies(inn: inn),
                  ),
                  Expanded(
                    child: BlocBuilder<SearchCubit, SearchState>(
                      builder: (context, state) => state.when(
                        initial: () => const SizedBox(),
                        notFound: () =>
                            TextResultView(strings.not_found_message),
                        failed: () => TextResultView(strings.error_message),
                        inProgress: () =>
                            const Center(child: CupertinoActivityIndicator()),
                        success: (companies, selectedCompany) =>
                            ListView.separated(
                              padding: const EdgeInsets.symmetric(vertical: 20),
                              shrinkWrap: true,
                              separatorBuilder: (_, _) =>
                                  const SizedBox(height: 8),
                              itemBuilder: (context, index) {
                                final company = companies[index];
                                return CompanyCard(
                                  company,
                                  onTap: () {
                                    context.read<SearchCubit>().selectCompany(
                                      company,
                                    );
                                  },
                                );
                              },
                              itemCount: companies.length,
                            ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

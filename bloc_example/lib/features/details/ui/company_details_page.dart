import 'package:bloc_example/features/details/ui/components/organization_details_card.dart';
import 'package:bloc_example/features/details/ui/cubit/details_cubit.dart';
import 'package:bloc_example/features/details/ui/cubit/details_state.dart';

import 'package:bloc_example/generated/l10n.dart';
import 'package:bloc_example/core/di/service_locator.dart';
import 'package:bloc_example/features/search/search.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CompanyDetailsPage extends StatelessWidget {
  final Company? company;
  final String companyId;

  const CompanyDetailsPage({super.key, this.company, required this.companyId});

  @override
  Widget build(BuildContext context) {
    final strings = Strings.of(context);
    final theme = Theme.of(context);

    return BlocProvider<DetailsCubit>(
      create: (context) =>
          DetailsCubit(dadataRepository: getIt<IDadataRepository>())
            ..init(companyId: companyId, company: company),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          leading: IconButton(
            onPressed: () {
              GoRouter.of(context).pop();
            },
            icon: Icon(Icons.arrow_back_ios),
          ),
          title: Text(
            strings.details_title,
            style: theme.textTheme.titleLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          centerTitle: true,
        ),

        body: SafeArea(
          child: Builder(
            builder: (context) {
              return BlocBuilder<DetailsCubit, DetailsState>(
                builder: (context, state) => state.when(
                  initial: () => const SizedBox(),
                  notFound: () => TextResultView(strings.not_found_message),
                  failed: () => TextResultView(strings.error_message),
                  inProgress: () =>
                      const Center(child: CupertinoActivityIndicator()),
                  success: (company) => OrganizationDetailsCard(
                    name: company.name,
                    ogrn: company.ogrn,
                    address: company.address,
                    kpp: company.kpp,
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

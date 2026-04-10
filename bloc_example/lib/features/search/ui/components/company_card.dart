import 'package:bloc_example/features/search/domain/model/company.dart';
import 'package:bloc_example/features/search/ui/components/info_row.dart';
import 'package:bloc_example/generated/l10n.dart';
import 'package:flutter/material.dart';

class CompanyCard extends StatelessWidget {
  final Company company;
  final VoidCallback? onTap;
  const CompanyCard(this.company, {super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    final strings = Strings.of(context);

    return GestureDetector(
      onTap: () {
        onTap?.call();
      },
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InfoRow(label: strings.name_label, value: company.name),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  InfoRow(label: strings.ogrn_label, value: company.ogrn),
                  const SizedBox(width: 18),
                  InfoRow(label: strings.kpp_label, value: company.kpp),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

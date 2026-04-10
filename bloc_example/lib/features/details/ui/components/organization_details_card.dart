import 'package:bloc_example/features/search/ui/components/info_row.dart';
import 'package:bloc_example/generated/l10n.dart';
import 'package:flutter/material.dart';

class OrganizationDetailsCard extends StatelessWidget {
  final String name;
  final String ogrn;
  final String address;
  final String kpp;

  const OrganizationDetailsCard({
    super.key,
    required this.name,
    required this.ogrn,
    required this.address,
    required this.kpp,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final strings = Strings.of(context);

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            strings.details_description_title,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          InfoRow(label: strings.name_label, value: name),
          const SizedBox(height: 12),
          InfoRow(label: strings.ogrn_label, value: ogrn),
          const SizedBox(height: 12),
          InfoRow(label: strings.kpp_label, value: kpp),
          const SizedBox(height: 12),
          InfoRow(label: strings.adress_label, value: address),
        ],
      ),
    );
  }
}

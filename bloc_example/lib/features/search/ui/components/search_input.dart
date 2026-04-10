import 'package:bloc_example/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SearchInput extends StatelessWidget {
  final VoidCallback? clearInput;
  final EdgeInsets margin;
  final Function(String) onSubmitted;

  const SearchInput({
    super.key,
    required this.onSubmitted,
    this.clearInput,
    this.margin = EdgeInsets.zero,
  });

  @override
  Widget build(BuildContext context) {
    final strings = Strings.of(context);

    return Padding(
      padding: margin,
      child: TextField(
        textInputAction: TextInputAction.search,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(
          hintText: strings.inn_hint,
          suffixIcon: clearInput != null
              ? IconButton(
                  iconSize: 18,
                  icon: Icon(Icons.cancel, color: Colors.grey),
                  onPressed: () {},
                )
              : null,
        ),
        onSubmitted: onSubmitted,
      ),
    );
  }
}

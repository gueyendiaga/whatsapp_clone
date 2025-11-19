import 'package:flutter/material.dart';

import '../../core/constants/app_sizes.dart';

class SearchBarWidget extends StatelessWidget {
  final ValueChanged<String>? onChanged;
  const SearchBarWidget({super.key, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        hintText: 'Rechercher',
        fillColor: Colors.grey[200],
        filled: true,
        prefixIcon: Icon(Icons.search),
        contentPadding: EdgeInsets.symmetric(vertical: AppSizes.small),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.large),
          borderSide: BorderSide.none,
        ),
      ),
      onChanged: onChanged,
    );
  }
}
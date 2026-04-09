import 'package:flutter/material.dart';

class CustomDivider extends StatelessWidget {
  const CustomDivider({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Divider(
      height: 1, 
      thickness: 1, 
      color: theme.dividerColor.withOpacity(0.05),
    );
  }
}
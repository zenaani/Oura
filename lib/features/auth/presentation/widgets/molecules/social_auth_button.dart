import 'package:flutter/material.dart';

class SocialAuthButton extends StatelessWidget {
  final String label;
  final Widget icon;
  final VoidCallback onTap;

  const SocialAuthButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return OutlinedButton.icon(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(double.infinity, 56),
        backgroundColor: theme.colorScheme.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        side: BorderSide(color: theme.dividerColor.withOpacity(0.2)),
        foregroundColor: theme.colorScheme.onSurface,
      ),
      onPressed: onTap,
      icon: icon,
      label: Text(
        label,
        style: TextStyle(
          color: theme.colorScheme.onSurface, 
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

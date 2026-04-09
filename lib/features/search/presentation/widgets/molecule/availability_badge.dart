import 'package:flutter/material.dart';

class AvailabilityBadge extends StatelessWidget {
  final int stock;
  final String status;

  const AvailabilityBadge({
    super.key,
    required this.stock,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final bool inStock = stock > 0;
    final Color color = inStock ? Colors.green : Colors.red;

    return Row(
      children: [
        Icon(
          inStock ? Icons.check_circle_outline : Icons.error_outline,
          color: color,
          size: 18,
        ),
        const SizedBox(width: 6),
        Text(
          status,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
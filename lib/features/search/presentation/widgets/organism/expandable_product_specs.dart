import 'package:flutter/material.dart';
import 'package:oura/features/search/presentation/widgets/atom/spec_row.dart';

class ExpandableProductSpecs extends StatefulWidget {
  final dynamic product;

  const ExpandableProductSpecs({super.key, required this.product});

  @override
  State<ExpandableProductSpecs> createState() => _ExpandableProductSpecsState();
}

class _ExpandableProductSpecsState extends State<ExpandableProductSpecs> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          alignment: Alignment.topCenter,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.product.description,
                maxLines: _isExpanded ? null : 3,
                overflow: _isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 15,
                  height: 1.6,
                  color: Colors.grey.shade700,
                ),
              ),
              if (_isExpanded) ...[
                const SizedBox(height: 24),
                const Text(
                  'Specifications',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                SpecRow(icon: Icons.scale, title: 'Weight', value: '${widget.product.weight} oz'),
                SpecRow(
                  icon: Icons.straighten,
                  title: 'Dimensions',
                  value: '${widget.product.dimensions.width} x ${widget.product.dimensions.height} x ${widget.product.dimensions.depth} cm',
                ),
                SpecRow(icon: Icons.security, title: 'Warranty', value: widget.product.warrantyInformation),
                SpecRow(icon: Icons.local_shipping_outlined, title: 'Shipping', value: widget.product.shippingInformation),
                SpecRow(icon: Icons.assignment_return_outlined, title: 'Returns', value: widget.product.returnPolicy),
              ],
            ],
          ),
        ),
        const SizedBox(height: 8),
        Center(
          child: TextButton(
            onPressed: () => setState(() => _isExpanded = !_isExpanded),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  _isExpanded ? 'View Less' : 'View More',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(
                  _isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                  color: Theme.of(context).colorScheme.primary,
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
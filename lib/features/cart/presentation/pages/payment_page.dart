import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:oura/features/cart/presentation/providers/cart_providers.dart';
import 'package:oura/shared/widgets/atoms/primary_button.dart';

class PaymentPage extends ConsumerStatefulWidget {
  const PaymentPage({super.key});

  @override
  ConsumerState<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends ConsumerState<PaymentPage> {
  bool _isProcessing = false;
  bool _isSuccess = false;

  void _processPayment() async {
    setState(() => _isProcessing = true);

    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    ref.read(cartControllerProvider.notifier).clearCart();

    setState(() {
      _isProcessing = false;
      _isSuccess = true;
    });

    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    context.go('/explore');
  }

  @override
  Widget build(BuildContext context) {
    final cartState = ref.watch(cartControllerProvider);
    final total = cartState.value?.total ?? 0.0;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout', style: TextStyle(fontWeight: FontWeight.bold))),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 500),
            child: _isSuccess 
                ? _buildSuccessView(theme) 
                : _buildPaymentForm(theme, total),
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentForm(ThemeData theme, double total) {
    return Column(
      key: const ValueKey('payment_form'),
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.credit_card, size: 80, color: theme.colorScheme.onSurface.withOpacity(0.1)),
        const SizedBox(height: 24),
        Text(
          'Total to Pay: \$${total.toStringAsFixed(2)}',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.primary,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'This is a secure, simulated payment gateway.',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 48),
        PrimaryButton(
          label: 'Confirm & Pay Now',
          isLoading: _isProcessing,
          onPressed: _isProcessing ? null : _processPayment,
        ),
      ],
    );
  }

  Widget _buildSuccessView(ThemeData theme) {
    return Column(
      key: const ValueKey('success_view'),
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.check_circle, size: 100, color: Colors.green),
        const SizedBox(height: 24),
        Text(
          'Payment Successful!',
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: Colors.green,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Redirecting to home...',
          style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
        ),
      ],
    );
  }
}
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:oura/core/constants/app_images.dart';
import 'package:oura/features/auth/presentation/providers/auth_controller.dart';
import 'package:oura/features/auth/presentation/widgets/atoms/custom_text_field.dart';
import 'package:oura/shared/widgets/atoms/primary_button.dart';
import 'package:oura/features/auth/presentation/widgets/molecules/social_auth_button.dart';
import 'package:oura/features/auth/presentation/pages/register_page.dart';
import 'package:oura/core/utils/app_validators.dart';
import 'package:oura/l10n/app_localizations.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _hasSubmitted = false;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    ref.listen(authControllerProvider, (previous, next) {
      if (next.isLoading) return;

      if (next.hasError) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(next.error.toString()),
              backgroundColor: theme.colorScheme.error,
            ),
          );
      } else if (next.hasValue && next.value == true) {
        Navigator.pushReplacementNamed(context, '/home');
      }
    });

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          autovalidateMode: _hasSubmitted 
              ? AutovalidateMode.onUserInteraction 
              : AutovalidateMode.disabled,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              l10n.welcome,
              style: theme.textTheme.headlineLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.signInSubtitle,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface.withOpacity(0.6),
              ),
            ),
            const SizedBox(height: 40),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                l10n.username,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 12),
            CustomTextField(
              controller: _usernameController,
              hintText: l10n.username,
              prefixIcon: Icons.person_outline,
              validator: (val) => AppValidators.validateUsername(val, l10n.usernameRequired),
            ),

            const SizedBox(height: 24),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                l10n.password,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 12),
            CustomTextField(
              controller: _passwordController,
              hintText: "*******",
              prefixIcon: Icons.lock_outline,
              isPassword: _obscurePassword,
              suffixIcon: IconButton(
                icon: Icon(
                  _obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                  color: theme.colorScheme.onSurface.withOpacity(0.5),
                ),
                onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
              ),
              validator: (val) => AppValidators.validatePassword(val, l10n.passwordRequired),
            ),

            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {},
                child: Text(
                  l10n.forgotPassword,
                  style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 24),

            PrimaryButton(
              label: l10n.signIn,
              isLoading: authState.isLoading,
              onPressed: () {
                setState(() => _hasSubmitted = true);
                if (_formKey.currentState!.validate()) {
                  final username = _usernameController.text.trim();
                  final password = _passwordController.text.trim();
                  ref.read(authControllerProvider.notifier).login(username, password);
                }
              },
            ),

            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  l10n.newUser,
                  style: TextStyle(color: theme.colorScheme.onSurface.withOpacity(0.7)),
                ),
                TextButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const RegisterPage()),
                  ),
                  child: Text(
                    l10n.register,
                    style: TextStyle(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(child: Divider(color: theme.dividerColor.withOpacity(0.1))),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    l10n.or,
                    style: TextStyle(color: theme.colorScheme.onSurface.withOpacity(0.4)),
                  ),
                ),
                Expanded(child: Divider(color: theme.dividerColor.withOpacity(0.1))),
              ],
            ),
            const SizedBox(height: 30),
            SocialAuthButton(
              label: l10n.continueWithGoogle,
              icon: SvgPicture.asset(AppImages.icGoogle, height: 24),
              onTap: () {},
            ),
            const SizedBox(height: 16),
            SocialAuthButton(
              label: l10n.continueWithApple,
              icon: Icon(Icons.apple, color: theme.colorScheme.onSurface, size: 28),
              onTap: () {},
            ),
          ],
        ),
      ),
      ),
    );
  }
}

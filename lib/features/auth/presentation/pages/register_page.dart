import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:oura/core/constants/app_images.dart';
import 'package:oura/features/auth/presentation/widgets/atoms/custom_text_field.dart';
import 'package:oura/shared/widgets/atoms/primary_button.dart';
import 'package:oura/features/auth/presentation/widgets/molecules/social_auth_button.dart';
import 'package:oura/core/utils/app_validators.dart';
import 'package:oura/l10n/app_localizations.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  bool _hasSubmitted = false;
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: const BackButton(), backgroundColor: Colors.transparent, elevation: 0),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          autovalidateMode: _hasSubmitted 
              ? AutovalidateMode.onUserInteraction 
              : AutovalidateMode.disabled,
          child: Column(
          children: [
            Text(AppLocalizations.of(context)!.hello, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
            Text(AppLocalizations.of(context)!.createAccount, style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 30),
            _buildLabel(AppLocalizations.of(context)!.firstName),
            CustomTextField(
              controller: _firstNameController,
              hintText: AppLocalizations.of(context)!.firstName,
              validator: (v) => AppValidators.validateName(v, AppLocalizations.of(context)!.firstNameRequired),
            ),
            const SizedBox(height: 16),
            _buildLabel(AppLocalizations.of(context)!.lastName),
            CustomTextField(
              controller: _lastNameController,
              hintText: AppLocalizations.of(context)!.lastName,
              validator: (v) => AppValidators.validateName(v, AppLocalizations.of(context)!.lastNameRequired),
            ),
            const SizedBox(height: 16),
            _buildLabel(AppLocalizations.of(context)!.email),
            CustomTextField(
              controller: _emailController,
              hintText: AppLocalizations.of(context)!.email, 
              prefixIcon: Icons.email_outlined,
              validator: (v) => AppValidators.validateEmail(v, AppLocalizations.of(context)!.emailRequired),
            ),
            const SizedBox(height: 16),
            _buildLabel(AppLocalizations.of(context)!.password),
            CustomTextField(
              controller: _passwordController,
              hintText: "*******", 
              prefixIcon: Icons.lock_outline, 
              isPassword: _obscurePassword, 
              suffixIcon: IconButton(
                icon: Icon(
                  _obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
                ),
                onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
              ),
              validator: (v) => AppValidators.validatePassword(v, AppLocalizations.of(context)!.passwordRequired),
            ),
            const SizedBox(height: 30),
            PrimaryButton(
              label: AppLocalizations.of(context)!.signUp, 
              onPressed: () {
                setState(() => _hasSubmitted = true);
                if (_formKey.currentState!.validate()) {

                }
              }
            ),
            const SizedBox(height: 20),
            Text(AppLocalizations.of(context)!.or),
            const SizedBox(height: 20),
            SocialAuthButton(label: AppLocalizations.of(context)!.continueWithGoogle, icon: SvgPicture.asset(AppImages.icGoogle, height: 24), onTap: () {}),
            const SizedBox(height: 12),
            SocialAuthButton(label: AppLocalizations.of(context)!.continueWithApple, icon: const Icon(Icons.apple, color: Colors.black), onTap: () {}),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(AppLocalizations.of(context)!.alreadyHaveAccount),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Text(AppLocalizations.of(context)!.login, style: const TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ],
        ),
      ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Align(alignment: Alignment.centerLeft, child: Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.w500)),
    ));
  }
}
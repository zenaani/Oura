import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oura/core/localization/locale_provider.dart';
import 'package:oura/core/theme/theme_provider.dart';
import 'package:oura/features/auth/presentation/providers/auth_controller.dart';
import 'package:oura/features/profile/presentation/providers/profile_providers.dart';
import 'package:oura/features/profile/presentation/widgets/atoms/custom_divider.dart';
import 'package:oura/features/profile/presentation/widgets/atoms/profile_skeleton.dart';
import 'package:oura/features/profile/presentation/widgets/atoms/section_tile.dart';
import 'package:oura/features/profile/presentation/widgets/molecules/profile_tile.dart';
import 'package:oura/features/profile/presentation/widgets/organisms/profile_header.dart';
import 'package:oura/l10n/app_localizations.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(getProfileProvider);
    final theme = Theme.of(context);
    final themeMode = ref.watch(themeControllerProvider);
    final isDarkMode =
        themeMode == ThemeMode.dark ||
        (themeMode == ThemeMode.system &&
            MediaQuery.of(context).platformBrightness == Brightness.dark);

    return Scaffold(
      body: SafeArea(
        child: profileAsync.when(
          loading: () => const ProfileSkeleton(),
          error: (err, _) => Center(child: Text('Error: $err', style: TextStyle(color: theme.colorScheme.error))),
          data: (profile) => RefreshIndicator(
            color: theme.colorScheme.primary,
            onRefresh: () async {
              ref.invalidate(getProfileProvider);
            },
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProfileHeader(
                    name: profile.fullName,
                    email: profile.email,
                    imageUrl: profile.image,
                  ),
                  const SizedBox(height: 40),

                  SectionTitle(
                    AppLocalizations.of(context)!.contactInformation,
                  ),
                  const SizedBox(height: 12),
                  ProfileTile(
                    icon: Icons.phone_outlined,
                    title: AppLocalizations.of(context)!.phone,
                    value: profile.phone,
                  ),
                  const CustomDivider(),
                  ProfileTile(
                    icon: Icons.email_outlined,
                    title: AppLocalizations.of(context)!.email,
                    value: profile.email,
                  ),
                  const CustomDivider(),
                  ProfileTile(
                    icon: Icons.location_on_outlined,
                    title: AppLocalizations.of(context)!.location,
                    value: profile.address.displayLocation,
                  ),

                  const SizedBox(height: 32),

                  SectionTitle(AppLocalizations.of(context)!.appSettings),
                  const SizedBox(height: 12),
                  ProfileTile(
                    icon: Icons.language_outlined,
                    title: AppLocalizations.of(context)!.language,
                    onTap: () {
                      _showLanguagePicker(context, ref);
                    },
                  ),
                  const CustomDivider(),
                  ProfileTile(
                    icon: isDarkMode
                        ? Icons.dark_mode_outlined
                        : Icons.light_mode_outlined,
                    title: isDarkMode
                        ? AppLocalizations.of(context)!.darkTheme
                        : AppLocalizations.of(context)!.lightTheme,
                    trailing: Switch(
                      activeThumbColor: theme.colorScheme.primary,
                      value: isDarkMode,
                      onChanged: (v) {
                        ref
                            .read(themeControllerProvider.notifier)
                            .toggleTheme(v);
                      },
                    ),
                  ),

                  const SizedBox(height: 32),

                  ProfileTile(
                    icon: Icons.logout,
                    title: AppLocalizations.of(context)!.logOut,
                    onTap: () =>
                        ref.read(authControllerProvider.notifier).logout(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showLanguagePicker(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    showModalBottomSheet(
      context: context,
      backgroundColor: theme.colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(30),
        ),
      ),
      builder: (context) {
        return Consumer(
          builder: (context, ref, child) {
            final currentLocale = ref.watch(localeControllerProvider);

            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 32.0, horizontal: 16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    AppLocalizations.of(context)!.selectLanguage,
                    style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),
                  _buildLanguageOption(
                    context,
                    ref,
                    title: AppLocalizations.of(context)!.english,
                    code: 'en',
                    isSelected: currentLocale.languageCode == 'en',
                  ),
                  _buildLanguageOption(
                    context,
                    ref,
                    title: AppLocalizations.of(context)!.arabic,
                    code: 'ar',
                    isSelected: currentLocale.languageCode == 'ar',
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildLanguageOption(
    BuildContext context, 
    WidgetRef ref, {
    required String title, 
    required String code, 
    required bool isSelected,
  }) {
    final theme = Theme.of(context);
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isSelected ? theme.colorScheme.primary.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          Icons.language, 
          color: isSelected ? theme.colorScheme.primary : theme.colorScheme.onSurfaceVariant,
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          color: isSelected ? theme.colorScheme.primary : theme.colorScheme.onSurface,
        ),
      ),
      trailing: isSelected
          ? Icon(Icons.check_circle, color: theme.colorScheme.primary)
          : null,
      onTap: () {
        ref.read(localeControllerProvider.notifier).setLocale(Locale(code));
        Navigator.pop(context);
      },
    );
  }
}

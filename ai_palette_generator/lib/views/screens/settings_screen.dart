import 'package:ai_palette_generator/controllers/language_persistence_provider.dart';
import 'package:ai_palette_generator/localization/app_local.dart';
import 'package:ai_palette_generator/services/enhanced_theme_service.dart';
import 'package:ai_palette_generator/utils/responsive_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Get localization instance
    final l10n = AppLocal.of(context);

    // Get language notifier to change language
    final languageNotifier = ref.watch(languagePersistenceProvider.notifier);

    // Watch current language
    final currentLanguage = ref.watch(languagePersistenceProvider);

    // Get responsive padding based on screen size
    final padding = ResponsiveUtils.getResponsivePadding(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settingsScreenTitle),
        elevation: 0,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(padding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Language Setting Card
              _buildLanguageCard(
                context,
                l10n,
                languageNotifier,
                currentLanguage,
              ),
              const SizedBox(height: EnhancedAppSpacing.lg),

              // About App Card
              _buildSettingCard(
                context,
                icon: Icons.info_outline,
                title: l10n.aboutApp,
                subtitle: l10n.version,
                onTap: () => _showAboutDialog(context, l10n),
              ),
              const SizedBox(height: EnhancedAppSpacing.md),

              // Help & Support Card
              _buildSettingCard(
                context,
                icon: Icons.help_outline,
                title: l10n.helpAndSupport,
                subtitle: l10n.faqAndSupport,
                onTap: () => _showHelpDialog(context, l10n),
              ),
              const SizedBox(height: EnhancedAppSpacing.lg),

              // App Description Section
              _buildInfoSection(
                context,
                icon: Icons.lightbulb_outline,
                title: l10n.appTitle,
                description: l10n.appDescription,
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Build language selection card
  Widget _buildLanguageCard(
    BuildContext context,
    AppLocal l10n,
    LanguagePersistenceNotifier languageNotifier,
    Locale currentLanguage,
  ) {
    return Card(
      color: EnhancedAppColors.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(EnhancedAppBorderRadius.lg),
        side: const BorderSide(color: EnhancedAppColors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: EnhancedAppSpacing.lg,
          vertical: EnhancedAppSpacing.md,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title Row
            Row(
              children: [
                const Icon(Icons.language, color: EnhancedAppColors.primary),
                const SizedBox(width: EnhancedAppSpacing.md),
                Text(
                  l10n.languageLabel,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: EnhancedAppSpacing.md),

            // Language Buttons Row
            Row(
              children: [
                Expanded(
                  child: _buildLanguageButton(
                    context,
                    label: l10n.arabic,
                    languageCode: 'ar',
                    isSelected: currentLanguage.languageCode == 'ar',
                    onTap: () async {
                      await languageNotifier.setLanguage('ar');
                    },
                  ),
                ),
                const SizedBox(width: EnhancedAppSpacing.md),
                Expanded(
                  child: _buildLanguageButton(
                    context,
                    label: l10n.english,
                    languageCode: 'en',
                    isSelected: currentLanguage.languageCode == 'en',
                    onTap: () async {
                      await languageNotifier.setLanguage('en');
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Build language selection button with active/inactive state
  Widget _buildLanguageButton(
    BuildContext context, {
    required String label,
    required String languageCode,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(EnhancedAppBorderRadius.md),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: EnhancedAppSpacing.md,
            vertical: EnhancedAppSpacing.sm,
          ),
          decoration: BoxDecoration(
            border: Border.all(
              color: isSelected
                  ? EnhancedAppColors.primary
                  : EnhancedAppColors.border,
              width: isSelected ? 2 : 1,
            ),
            borderRadius: BorderRadius.circular(EnhancedAppBorderRadius.md),
            color: isSelected
                ? EnhancedAppColors.primary.withOpacity(0.1)
                : Colors.transparent,
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: isSelected
                  ? EnhancedAppColors.primary
                  : EnhancedAppColors.textSecondary,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }

  /// Build a settings card with icon, title, and subtitle
  Widget _buildSettingCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    VoidCallback? onTap,
  }) {
    return Card(
      color: EnhancedAppColors.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(EnhancedAppBorderRadius.lg),
        side: const BorderSide(color: EnhancedAppColors.border),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: EnhancedAppColors.primary),
        title: Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: EnhancedAppColors.textSecondary,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: EnhancedAppSpacing.lg,
          vertical: EnhancedAppSpacing.md,
        ),
      ),
    );
  }

  /// Build info section with icon and description
  Widget _buildInfoSection(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Card(
      color: EnhancedAppColors.primary.withOpacity(0.1),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(EnhancedAppBorderRadius.lg),
        side: BorderSide(color: EnhancedAppColors.primary.withOpacity(0.3)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: EnhancedAppSpacing.lg,
          vertical: EnhancedAppSpacing.md,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: EnhancedAppColors.primary, size: 24),
                const SizedBox(width: EnhancedAppSpacing.md),
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: EnhancedAppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: EnhancedAppSpacing.md),
            Text(description, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }

  /// Show about app dialog with app info
  void _showAboutDialog(BuildContext context, AppLocal l10n) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        icon: Icon(Icons.palette, size: 48, color: EnhancedAppColors.primary),
        title: Text(l10n.aboutApp),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // App Title
            Text(
              l10n.appTitle,
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),

            // App Version
            Text(
              l10n.version,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: Colors.grey.shade500),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),

            // App Description
            Text(
              l10n.appDescription,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.ok),
          ),
        ],
      ),
    );
  }

  /// Show frequently asked questions dialog
  void _showHelpDialog(BuildContext context, AppLocal l10n) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.helpAndSupport),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // FAQ Title
              Text(
                l10n.faqTitle,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              // FAQ Item 1
              _buildFAQItem(
                context,
                question: l10n.faqQuestion1,
                answer: l10n.faqAnswer1,
              ),
              const SizedBox(height: 12),

              // FAQ Item 2
              _buildFAQItem(
                context,
                question: l10n.faqQuestion2,
                answer: l10n.faqAnswer2,
              ),
              const SizedBox(height: 12),

              // FAQ Item 3
              _buildFAQItem(
                context,
                question: l10n.faqQuestion3,
                answer: l10n.faqAnswer3,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.ok),
          ),
        ],
      ),
    );
  }

  /// Build a single FAQ item with question and answer
  Widget _buildFAQItem(
    BuildContext context, {
    required String question,
    required String answer,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Question Text
        Text(
          question,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: EnhancedAppColors.primary,
          ),
        ),
        const SizedBox(height: 6),

        // Answer Text
        Text(
          answer,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Colors.grey.shade600,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}

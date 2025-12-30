import 'package:ai_palette_generator/localization/app_local.dart';
import 'package:ai_palette_generator/services/enhanced_theme_service.dart';
import 'package:ai_palette_generator/utils/responsive_utils.dart';
import 'package:ai_palette_generator/views/screens/generation/ai_generate_screen.dart';
import 'package:ai_palette_generator/views/screens/generation/base_color_generate_screen.dart';
import 'package:ai_palette_generator/views/screens/generation/industry_generate_screen.dart';
import 'package:ai_palette_generator/views/screens/generation/random_generate_screen.dart';
import 'package:ai_palette_generator/views/screens/gradient_generator_screen.dart';
import 'package:ai_palette_generator/views/screens/upload_screen.dart';
import 'package:ai_palette_generator/views/widgets/option_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  /// Navigate to a new screen with smooth transition
  void _navigateTo(BuildContext context, Widget screen) {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => screen,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.1),
                end: Offset.zero,
              ).animate(animation),
              child: child,
            ),
          );
        },
        transitionDuration: const Duration(milliseconds: 400),
      ),
    );
  }

  /// Get responsive grid columns based on screen width
  int _getCrossAxisCount(double screenWidth) {
    if (screenWidth >= 1200) {
      return 4; // Desktop: 4 columns
    } else if (screenWidth >= 900) {
      return 3; // Large tablet: 3 columns
    } else if (screenWidth >= 600) {
      return 2; // Tablet landscape: 2 columns
    } else {
      return 1; // Mobile: 1 column (full width)
    }
  }

  /// Get responsive aspect ratio for grid items
  double _getChildAspectRatio(double screenWidth) {
    if (screenWidth >= 1200) {
      return 1.3; // Desktop: wider cards
    } else if (screenWidth >= 600) {
      return 1.0; // Tablet: balanced cards
    } else {
      return 1.1; // Mobile: slightly wider
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Get localization instance
    final l10n = AppLocal.of(context);
    final theme = Theme.of(context);

    // Define all available generation options
    final List<Map<String, dynamic>> options = [
      {
        'title': l10n.homeAiGeneratorTitle,
        'subtitle': l10n.homeAiGeneratorSubtitle,
        'icon': Icons.auto_awesome,
        'color': Colors.purpleAccent,
        'onTap': () => _navigateTo(context, const AiGenerateScreen()),
      },
      {
        'title': l10n.homeRandomGeneratorTitle,
        'subtitle': l10n.homeRandomGeneratorSubtitle,
        'icon': Icons.shuffle,
        'color': Colors.orangeAccent,
        'onTap': () => _navigateTo(context, const RandomGenerateScreen()),
      },
      {
        'title': l10n.homeBaseColorGeneratorTitle,
        'subtitle': l10n.homeBaseColorGeneratorSubtitle,
        'icon': Icons.colorize,
        'color': Colors.blueAccent,
        'onTap': () => _navigateTo(context, const BaseColorGenerateScreen()),
      },
      {
        'title': l10n.homeIndustryGeneratorTitle,
        'subtitle': l10n.homeIndustryGeneratorSubtitle,
        'icon': Icons.business_center_outlined,
        'color': Colors.teal,
        'onTap': () => _navigateTo(context, const IndustryGenerateScreen()),
      },
      {
        'title': l10n.homeUploadImageTitle,
        'subtitle': l10n.homeUploadImageSubtitle,
        'icon': Icons.image_search,
        'color': Colors.greenAccent,
        'onTap': () => _navigateTo(context, const UploadScreen()),
      },
      {
        'title': l10n.homeGradientGeneratorTitle,
        'subtitle': l10n.homeGradientGeneratorSubtitle,
        'icon': Icons.gradient_outlined,
        'color': Colors.pinkAccent,
        'onTap': () => _navigateTo(context, const GradientGeneratorScreen()),
      },
    ];

    // Get responsive values
    final padding = ResponsiveUtils.getResponsivePadding(context);
    final isMobile = ResponsiveUtils.isMobile(context);

    final titleFontSize = ResponsiveUtils.getResponsiveFontSize(
      context,
      mobileSize: 24,
      tabletSize: 28,
      desktopSize: 32,
    );

    final subtitleFontSize = ResponsiveUtils.getResponsiveFontSize(
      context,
      mobileSize: 12,
      tabletSize: 13,
      desktopSize: 14,
    );

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section with Title and Subtitle
            Padding(
              padding: EdgeInsets.fromLTRB(
                padding,
                padding * 1.2,
                padding,
                padding * 0.8,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // App Title
                  Text(
                    l10n.appTitle,
                    style: theme.textTheme.headlineLarge?.copyWith(
                      fontSize: titleFontSize,
                      fontWeight: FontWeight.bold,
                      color: EnhancedAppColors.textPrimary,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: isMobile ? 8 : 12),

                  // Subtitle
                  SizedBox(
                    width: double.maxFinite,
                    child: Text(
                      l10n.homeGeneratePaletteSubtitle,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontSize: subtitleFontSize,
                        color: EnhancedAppColors.textSecondary,
                        height: 1.4,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),

            // Grid Section - Responsive Grid Layout
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  // Calculate grid parameters based on screen width
                  final int crossAxisCount = _getCrossAxisCount(
                    constraints.maxWidth,
                  );

                  final double childAspectRatio = _getChildAspectRatio(
                    constraints.maxWidth,
                  );

                  final double spacing = ResponsiveUtils.getResponsiveSpacing(
                    context,
                    mobileValue: 10,
                    tabletValue: 14,
                    desktopValue: 18,
                  );

                  return GridView.count(
                    padding: EdgeInsets.all(padding),
                    crossAxisCount: crossAxisCount,
                    crossAxisSpacing: spacing,
                    mainAxisSpacing: spacing,
                    childAspectRatio: childAspectRatio,
                    children: options.map((option) {
                      return OptionCard(
                        title: option['title'] as String,
                        subtitle: option['subtitle'] as String,
                        icon: option['icon'] as IconData,
                        color: option['color'] as Color,
                        onTap: option['onTap'] as VoidCallback,
                      );
                    }).toList(),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

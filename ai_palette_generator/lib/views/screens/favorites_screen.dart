import 'package:ai_palette_generator/controllers/favorites_controller.dart';
import 'package:ai_palette_generator/controllers/gradient_favorites_controller.dart';
import 'package:ai_palette_generator/localization/app_local.dart';
import 'package:ai_palette_generator/services/enhanced_theme_service.dart';
import 'package:ai_palette_generator/utils/error_handler_utils.dart';
import 'package:ai_palette_generator/utils/responsive_utils.dart';
import 'package:ai_palette_generator/views/widgets/favorite_gradient_card.dart';
import 'package:ai_palette_generator/views/widgets/favorite_palette_card.dart';
import 'package:ai_palette_generator/views/screens/gradient_generator_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FavoritesScreen extends ConsumerStatefulWidget {
  const FavoritesScreen({super.key});

  @override
  ConsumerState<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends ConsumerState<FavoritesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  /// Navigate to gradient editor with smooth transition
  void _navigateToGradient(BuildContext context, dynamic gradient) {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            GradientGeneratorScreen(
          existingGradient: gradient,
        ),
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocal.of(context);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.navFavorites),
        elevation: 0,
        backgroundColor: theme.scaffoldBackgroundColor,
        bottom: TabBar(
          controller: _tabController,
          labelColor: EnhancedAppColors.primary,
          unselectedLabelColor: EnhancedAppColors.textSecondary,
          indicatorColor: EnhancedAppColors.primary,
          indicatorSize: TabBarIndicatorSize.label,
          tabs: [
            Tab(text: l10n.gradientColors),
            Tab(text: l10n.homeGeneratePaletteTitle),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Gradient Favorites Tab
          _buildGradientFavoritesTab(context, l10n),

          // Palette Favorites Tab
          _buildPaletteFavoritesTab(context, l10n),
        ],
      ),
    );
  }

  /// Build gradient favorites tab
  Widget _buildGradientFavoritesTab(BuildContext context, AppLocal l10n) {
    final gradientFavorites = ref.watch(gradientFavoritesProvider);
    final padding = ResponsiveUtils.getResponsivePadding(context);

    if (gradientFavorites.isEmpty) {
      return _buildEmptyState(
        context,
        icon: Icons.gradient_outlined,
        title: l10n.favoritesEmptyTitle,
        subtitle: l10n.favoritesEmptySubtitle,
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = _getCrossAxisCount(constraints.maxWidth);
        final spacing = ResponsiveUtils.getResponsiveSpacing(
          context,
          mobileValue: 10,
          tabletValue: 12,
          desktopValue: 16,
        );

        return GridView.count(
          padding: EdgeInsets.all(padding),
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: spacing,
          mainAxisSpacing: spacing,
          childAspectRatio: 1.2,
          children: gradientFavorites.map((gradient) {
            return FavoriteGradientCard(
              gradient: gradient,
              onTap: () => _navigateToGradient(context, gradient),
              onDelete: () async {
                final confirmed = await ErrorHandlerUtils.showConfirmationDialog(
                  context,
                  title: l10n.delete,
                  message: '${l10n.deleteConfirm}?',
                );
                if (confirmed && mounted) {
                  final success = await ref
                      .read(gradientFavoritesProvider.notifier)
                      .removeGradient(gradient.id);
                  if (success && mounted) {
                    ErrorHandlerUtils.showSuccessSnackBar(
                      context,
                      message: l10n.gradientRemovedFromFavorites,
                    );
                  }
                }
              },
            );
          }).toList(),
        );
      },
    );
  }

  /// Build palette favorites tab
  Widget _buildPaletteFavoritesTab(BuildContext context, AppLocal l10n) {
    final paletteFavorites = ref.watch(favoritesProvider);
    final padding = ResponsiveUtils.getResponsivePadding(context);

    if (paletteFavorites.isEmpty) {
      return _buildEmptyState(
        context,
        icon: Icons.palette_outlined,
        title: l10n.favoritesEmptyTitle,
        subtitle: l10n.favoritesEmptySubtitle,
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = _getCrossAxisCount(constraints.maxWidth);
        final spacing = ResponsiveUtils.getResponsiveSpacing(
          context,
          mobileValue: 10,
          tabletValue: 12,
          desktopValue: 16,
        );

        return GridView.count(
          padding: EdgeInsets.all(padding),
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: spacing,
          mainAxisSpacing: spacing,
          childAspectRatio: 1.0,
          children: paletteFavorites.map((palette) {
            return FavoritePaletteCard(
              palette: palette,
              onDelete: () async {
                final confirmed = await ErrorHandlerUtils.showConfirmationDialog(
                  context,
                  title: l10n.delete,
                  message: '${l10n.deleteConfirm}?',
                );
                if (confirmed && mounted) {
                  final success = await ref
                      .read(favoritesProvider.notifier)
                      .removePalette(palette.id);
                  if (success && mounted) {
                    ErrorHandlerUtils.showSuccessSnackBar(
                      context,
                      message: '${l10n.delete} ${l10n.success}',
                    );
                  }
                }
              },
            );
          }).toList(),
        );
      },
    );
  }

  /// Build empty state view
  Widget _buildEmptyState(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    final theme = Theme.of(context);
    final padding = ResponsiveUtils.getResponsivePadding(context);

    return Center(
      child: Padding(
        padding: EdgeInsets.all(padding),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 64,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 24),
            Text(
              title,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              subtitle,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.grey.shade600,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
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
      return 2; // Tablet: 2 columns
    } else {
      return 1; // Mobile: 1 column
    }
  }
}

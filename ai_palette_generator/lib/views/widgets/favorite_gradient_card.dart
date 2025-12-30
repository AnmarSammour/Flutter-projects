import 'package:ai_palette_generator/models/gradient_alignment_type.dart';
import 'package:ai_palette_generator/models/gradient_palette.dart';
import 'package:ai_palette_generator/localization/app_local.dart';
import 'package:ai_palette_generator/services/enhanced_theme_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class FavoriteGradientCard extends StatelessWidget {
  final GradientPalette gradient;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const FavoriteGradientCard({
    super.key,
    required this.gradient,
    required this.onTap,
    required this.onDelete,
  });

  /// Build gradient based on alignment type
  Gradient _buildGradient() {
    switch (gradient.alignmentType) {
      case GradientAlignmentType.radial:
        return RadialGradient(colors: gradient.colors);
      case GradientAlignmentType.linearTopBottom:
        return LinearGradient(
          colors: gradient.colors,
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
      case GradientAlignmentType.linearTopLeftBottomRight:
        return LinearGradient(
          colors: gradient.colors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case GradientAlignmentType.linearBottomLeftTopRight:
        return LinearGradient(
          colors: gradient.colors,
          begin: Alignment.bottomLeft,
          end: Alignment.topRight,
        );
      case GradientAlignmentType.linearLeftRight:
        return LinearGradient(
          colors: gradient.colors,
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        );
    }
  }

  /// Copy CSS code to clipboard
  void _copyCssCode(BuildContext context) {
    final l10n = AppLocal.of(context);
    final colorsString = gradient.colors
        .map((c) => '#${c.value.toRadixString(16).substring(2).toUpperCase()}')
        .join(', ');
    String cssCode;

    if (gradient.alignmentType == GradientAlignmentType.radial) {
      cssCode = 'background: radial-gradient(circle, $colorsString);';
    } else {
      String direction = 'to right';
      switch (gradient.alignmentType) {
        case GradientAlignmentType.linearTopBottom:
          direction = 'to bottom';
          break;
        case GradientAlignmentType.linearTopLeftBottomRight:
          direction = 'to bottom right';
          break;
        case GradientAlignmentType.linearBottomLeftTopRight:
          direction = 'to top right';
          break;
        default:
          direction = 'to right';
      }
      cssCode = 'background: linear-gradient($direction, $colorsString);';
    }

    Clipboard.setData(ClipboardData(text: cssCode));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.gradientCodeCopied),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocal.of(context);

    return Card(
      color: EnhancedAppColors.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: EnhancedAppColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Gradient Preview
            Expanded(
              child: Container(
                decoration: BoxDecoration(gradient: _buildGradient()),
              ),
            ),

            // Action Bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              color: theme.cardColor.withOpacity(0.8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Gradient Type Label
                  Expanded(
                    child: Text(
                      l10n.gradientType,
                      style: theme.textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),

                  // Action Buttons
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Copy CSS Code Button
                      IconButton(
                        icon: const Icon(Icons.code, size: 18),
                        tooltip: l10n.gradientCopyCode,
                        onPressed: () => _copyCssCode(context),
                        constraints: const BoxConstraints(
                          minWidth: 32,
                          minHeight: 32,
                        ),
                        padding: const EdgeInsets.all(4),
                      ),

                      // Delete Button
                      IconButton(
                        icon: const Icon(Icons.delete_outline, size: 18),
                        tooltip: l10n.removeFavoriteTooltip,
                        onPressed: onDelete,
                        constraints: const BoxConstraints(
                          minWidth: 32,
                          minHeight: 32,
                        ),
                        padding: const EdgeInsets.all(4),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

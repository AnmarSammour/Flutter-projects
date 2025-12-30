import 'package:ai_palette_generator/services/enhanced_theme_service.dart';
import 'package:ai_palette_generator/utils/responsive_utils.dart';
import 'package:flutter/material.dart';

class OptionCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const OptionCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  State<OptionCard> createState() => _OptionCardState();
}

class _OptionCardState extends State<OptionCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveUtils.isMobile(context);

    // Responsive font sizes for title and subtitle
    final titleFontSize = ResponsiveUtils.getResponsiveFontSize(
      context,
      mobileSize: 13,
      tabletSize: 14,
      desktopSize: 15,
    );

    final subtitleFontSize = ResponsiveUtils.getResponsiveFontSize(
      context,
      mobileSize: 11,
      tabletSize: 12,
      desktopSize: 13,
    );

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _isHovered ? 1.03 : 1.0,
          duration: const Duration(milliseconds: 170),
          child: Card(
            elevation: _isHovered ? 10 : 4,
            color: EnhancedAppColors.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(EnhancedAppBorderRadius.lg),
              side: BorderSide(
                color: widget.color.withOpacity(_isHovered ? 0.8 : 0.3),
                width: 2,
              ),
            ),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(EnhancedAppBorderRadius.lg),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    EnhancedAppColors.surface,
                    EnhancedAppColors.surfaceVariant,
                  ],
                ),
              ),
              padding: const EdgeInsets.all(EnhancedAppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Icon container
                  Container(
                    padding: const EdgeInsets.all(EnhancedAppSpacing.md),
                    decoration: BoxDecoration(
                      color: widget.color.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(
                        EnhancedAppBorderRadius.md,
                      ),
                    ),
                    child: Icon(
                      widget.icon,
                      color: widget.color,
                      size: isMobile ? 28 : 32,
                    ),
                  ),
                  const SizedBox(height: EnhancedAppSpacing.sm),

                  // Title text (wrapped, no overflow)
                  Text(
                    widget.title,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: EnhancedAppColors.textPrimary,
                      fontSize: titleFontSize,
                    ),
                    maxLines: 2,
                    softWrap: true,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: EnhancedAppSpacing.xs),

                  // Subtitle text (wrapped, more lines on small screens)
                  Flexible(
                    child: Text(
                      widget.subtitle,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: EnhancedAppColors.textSecondary,
                        height: 1.3,
                        fontSize: subtitleFontSize,
                      ),
                      maxLines: isMobile ? 3 : 2,
                      softWrap: true,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

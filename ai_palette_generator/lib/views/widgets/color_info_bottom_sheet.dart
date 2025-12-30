import 'package:ai_palette_generator/localization/app_local.dart';
import 'package:ai_palette_generator/services/enhanced_theme_service.dart';
import 'package:ai_palette_generator/utils/color_formatting_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ColorInfoBottomSheet extends StatelessWidget {
  final Color color;
  final String? colorName;

  const ColorInfoBottomSheet({
    super.key,
    required this.color,
    this.colorName,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocal.of(context);
    final theme = Theme.of(context);
    final colorInfo = ColorFormattingUtils.getColorInfo(color);

    return Container(
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: DraggableScrollableSheet(
        initialChildSize: 0.6,
        minChildSize: 0.4,
        maxChildSize: 0.95,
        builder: (context, scrollController) {
          return SingleChildScrollView(
            controller: scrollController,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  _buildHeader(context, theme, l10n),
                  const SizedBox(height: 20),

                  // Color Preview
                  _buildColorPreview(color, theme),
                  const SizedBox(height: 20),

                  // Color Formats Section
                  _buildSection(
                    context,
                    title: l10n.colorInfo,
                    children: [
                      _buildFormatCard(
                        context,
                        label: 'HEX',
                        value: colorInfo['hex'] as String,
                        format: 'hex',
                        color: color,
                      ),
                      _buildFormatCard(
                        context,
                        label: 'RGB',
                        value: colorInfo['rgb'] as String,
                        format: 'rgb',
                        color: color,
                      ),
                      _buildFormatCard(
                        context,
                        label: 'HSL',
                        value: colorInfo['hsl'] as String,
                        format: 'hsl',
                        color: color,
                      ),
                      _buildFormatCard(
                        context,
                        label: l10n.copyFlutterCode,
                        value: colorInfo['flutter'] as String,
                        format: 'flutter',
                        color: color,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Color Properties Section
                  _buildSection(
                    context,
                    title: l10n.colorAnalysisTitle,
                    children: [
                      _buildPropertyItem(
                        context,
                        label: l10n.brightness,
                        value: '${colorInfo['brightness']}%',
                      ),
                      _buildPropertyItem(
                        context,
                        label: l10n.saturation,
                        value: '${colorInfo['saturation']}%',
                      ),
                      _buildPropertyItem(
                        context,
                        label: l10n.lightness,
                        value: '${colorInfo['lightness']}%',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader(
    BuildContext context,
    ThemeData theme,
    AppLocal l10n,
  ) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                colorName ?? l10n.colorInfo,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                ColorFormattingUtils.toHexWithHash(color),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.grey.shade500,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
      ],
    );
  }

  Widget _buildColorPreview(Color color, ThemeData theme) {
    return Container(
      height: 120,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.grey.shade300,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(
    BuildContext context, {
    required String title,
    required List<Widget> children,
  }) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        ...children,
      ],
    );
  }

  Widget _buildFormatCard(
    BuildContext context, {
    required String label,
    required String value,
    required String format,
    required Color color,
  }) {
    final theme = Theme.of(context);
    return Card(
      color: EnhancedAppColors.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: const BorderSide(color: EnhancedAppColors.border),
      ),
      child: ListTile(
        title: Text(label, style: theme.textTheme.labelMedium),
        subtitle: Text(
          value,
          style: theme.textTheme.bodySmall?.copyWith(
            fontFamily: 'monospace',
            color: Colors.grey.shade600,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: IconButton(
          icon: const Icon(Icons.copy_outlined, size: 18),
          onPressed: () {
            ColorFormattingUtils.copyColorToClipboard(color, format);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('${label} ${AppLocal.of(context).copiedMessage}'),
                duration: const Duration(seconds: 1),
                behavior: SnackBarBehavior.floating,
              ),
            );
          },
          tooltip: 'Copy $label',
        ),
      ),
    );
  }

  Widget _buildPropertyItem(
    BuildContext context, {
    required String label,
    required String value,
  }) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: theme.textTheme.bodyMedium,
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: EnhancedAppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              value,
              style: theme.textTheme.labelMedium?.copyWith(
                color: EnhancedAppColors.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Show color info bottom sheet
void showColorInfoBottomSheet(
  BuildContext context, {
  required Color color,
  String? colorName,
}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => ColorInfoBottomSheet(
      color: color,
      colorName: colorName,
    ),
  );
}

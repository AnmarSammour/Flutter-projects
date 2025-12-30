import 'package:ai_palette_generator/controllers/favorites_controller.dart';
import 'package:ai_palette_generator/controllers/palette_generator_controller.dart';
import 'package:ai_palette_generator/localization/app_local.dart';
import 'package:ai_palette_generator/models/industry_type.dart';
import 'package:ai_palette_generator/services/enhanced_theme_service.dart';
import 'package:ai_palette_generator/utils/error_handler_utils.dart';
import 'package:ai_palette_generator/utils/responsive_utils.dart';
import 'package:ai_palette_generator/views/widgets/color_strip.dart';
import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class GenerateScreen extends ConsumerStatefulWidget {
  const GenerateScreen({super.key});

  @override
  ConsumerState<GenerateScreen> createState() => _GenerateScreenState();
}

class _GenerateScreenState extends ConsumerState<GenerateScreen> {
  int _colorCount = 5;
  Color? _baseColor;
  final TextEditingController _hexController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  IndustryType? _selectedIndustry;

  @override
  void dispose() {
    _hexController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  /// Open color picker dialog
  void _openColorPicker() {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => AlertDialog(
        title: Text(AppLocal.of(context).pickColorButton),
        content: SingleChildScrollView(
          child: ColorPicker(
            pickerColor: _baseColor ?? Colors.blue,
            onColorChanged: (color) {
              setState(() {
                _baseColor = color;
                _hexController.text =
                    '#${color.value.toRadixString(16).substring(2).toUpperCase()}';
              });
            },
            enableAlpha: false,
            displayThumbColor: true,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(AppLocal.of(context).cancel),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              if (_baseColor != null) {
                ref
                    .read(paletteGeneratorProvider.notifier)
                    .generatePaletteFromBase(_baseColor!, count: _colorCount);
              }
            },
            child: Text(AppLocal.of(context).generateButton),
          ),
        ],
      ),
    );
  }

  /// Translate industry type to localized string
  String _translateIndustry(IndustryType type) {
    final l10n = AppLocal.of(context);
    switch (type) {
      case IndustryType.islamic:
        return l10n.industryIslamic;
      case IndustryType.educational:
        return l10n.industryEducational;
      case IndustryType.banking:
        return l10n.industryBanking;
      case IndustryType.tech:
        return l10n.industryTech;
      case IndustryType.health:
        return l10n.industryHealth;
      case IndustryType.food:
        return l10n.industryFood;
    }
  }

  @override
  Widget build(BuildContext context) {
    final paletteState = ref.watch(paletteGeneratorProvider);
    final l10n = AppLocal.of(context);
    final theme = Theme.of(context);
    final padding = ResponsiveUtils.getResponsivePadding(context);
    final isMobile = ResponsiveUtils.isMobile(context);

    // Build palette view with error handling
    final paletteView = paletteState.when(
      data: (palette) => Container(
        color: theme.scaffoldBackgroundColor,
        child: palette.colors.isEmpty
            ? Center(
                child: Text(l10n.noData, style: theme.textTheme.bodyMedium),
              )
            : Column(
                children: palette.colors
                    .map((c) => Expanded(child: ColorStrip(color: c)))
                    .toList(),
              ),
      ),
      loading: () => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            Text(l10n.loading, style: theme.textTheme.bodyMedium),
          ],
        ),
      ),
      error: (error, stackTrace) {
        ErrorHandlerUtils.logError('GenerateScreen', error, stackTrace);
        return Center(
          child: Padding(
            padding: EdgeInsets.all(padding),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline, size: 48, color: Colors.red.shade400),
                const SizedBox(height: 16),
                Text(
                  l10n.errorFailedToLoad,
                  style: theme.textTheme.titleMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  error.toString(),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.red.shade300,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );

    // Build control panel
    final controlPanelView = Container(
      padding: EdgeInsets.all(padding),
      color: theme.cardColor,
      constraints: BoxConstraints(maxWidth: isMobile ? double.infinity : 350),
      child: SingleChildScrollView(child: _buildControlPanel(l10n, theme)),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.generateScreenTitle),
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        actions: [
          // Save to favorites button
          paletteState.when(
            data: (palette) => IconButton(
              icon: const Icon(Icons.favorite_border),
              tooltip: l10n.savePaletteButton,
              onPressed: () {
                ref.read(favoritesProvider.notifier).addPalette(palette);
                ErrorHandlerUtils.showSuccessSnackBar(
                  context,
                  message: l10n.paletteSaved,
                );
              },
            ),
            loading: () => const Center(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            ),
            error: (_, __) => const SizedBox.shrink(),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Responsive layout: side by side on large screens
          if (constraints.maxWidth > 900) {
            return Row(
              children: [
                Expanded(flex: 3, child: paletteView),
                SizedBox(width: 350, child: controlPanelView),
              ],
            );
          } else {
            // Stacked layout for mobile/tablet
            return Column(
              children: [
                Expanded(flex: 2, child: paletteView),
                Expanded(flex: 1, child: controlPanelView),
              ],
            );
          }
        },
      ),
    );
  }

  /// Build the control panel with all options
  Widget _buildControlPanel(AppLocal l10n, ThemeData theme) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Color Count Selection
        _buildSectionTitle(l10n.colorCountLabel, theme),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: DropdownButton<int>(
                value: _colorCount,
                isExpanded: true,
                items: [2, 3, 4, 5]
                    .map(
                      (v) => DropdownMenuItem(
                        value: v,
                        child: Text(
                          '$v ${l10n.gradientColors}',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (newValue) {
                  if (newValue != null) {
                    setState(() => _colorCount = newValue);
                  }
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),

        // AI Description Section
        _buildSectionTitle(l10n.aiDescriptionLabel, theme),
        const SizedBox(height: 8),
        TextField(
          controller: _descriptionController,
          minLines: 2,
          maxLines: 3,
          decoration: InputDecoration(
            hintText: l10n.aiDescriptionHint,
            hintStyle: theme.textTheme.bodySmall?.copyWith(
              color: Colors.grey.shade600,
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 12,
            ),
          ),
          style: theme.textTheme.bodyMedium,
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            icon: const Icon(Icons.auto_awesome),
            label: Text(l10n.generateFromDescription),
            onPressed: () {
              ref
                  .read(paletteGeneratorProvider.notifier)
                  .generatePaletteFromText(
                    _descriptionController.text,
                    count: _colorCount,
                  );
            },
          ),
        ),
        const SizedBox(height: 24),

        // Base Color Section
        _buildSectionTitle(l10n.baseColorLabel, theme),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _hexController,
                decoration: InputDecoration(
                  hintText: '#RRGGBB',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  prefixIcon: _baseColor != null
                      ? Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: CircleAvatar(
                            backgroundColor: _baseColor,
                            radius: 12,
                          ),
                        )
                      : null,
                ),
                onSubmitted: (value) {
                  try {
                    final color = Color(
                      int.parse(value.replaceFirst('#', '0xff')),
                    );
                    setState(() => _baseColor = color);
                    ref
                        .read(paletteGeneratorProvider.notifier)
                        .generatePaletteFromBase(color, count: _colorCount);
                  } catch (e) {
                    ErrorHandlerUtils.showErrorSnackBar(
                      context,
                      message: 'Invalid hex color',
                    );
                  }
                },
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              icon: const Icon(Icons.palette_outlined),
              onPressed: _openColorPicker,
              tooltip: l10n.pickColorButton,
            ),
          ],
        ),
        const SizedBox(height: 24),

        // Industry Selection
        _buildSectionTitle(l10n.industryContextTitle, theme),
        const SizedBox(height: 8),
        DropdownButtonFormField<IndustryType>(
          value: _selectedIndustry,
          hint: Text(l10n.industryHintText, style: theme.textTheme.bodySmall),
          isExpanded: true,
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 8,
            ),
          ),
          items: IndustryType.values
              .map(
                (type) => DropdownMenuItem(
                  value: type,
                  child: Text(_translateIndustry(type)),
                ),
              )
              .toList(),
          onChanged: (newValue) {
            if (newValue != null) {
              setState(() => _selectedIndustry = newValue);
              ref
                  .read(paletteGeneratorProvider.notifier)
                  .generatePaletteForIndustry(newValue);
            }
          },
        ),
        const SizedBox(height: 24),

        // Random Generate Button
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            icon: const Icon(Icons.shuffle),
            label: Text(l10n.refreshButton),
            onPressed: () {
              ref
                  .read(paletteGeneratorProvider.notifier)
                  .generateRandomPalette(count: _colorCount);
            },
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
      ],
    );
  }

  /// Build section title with consistent styling
  Widget _buildSectionTitle(String title, ThemeData theme) {
    return Text(
      title,
      style: theme.textTheme.titleSmall?.copyWith(
        fontWeight: FontWeight.bold,
        color: EnhancedAppColors.textPrimary,
      ),
    );
  }
}

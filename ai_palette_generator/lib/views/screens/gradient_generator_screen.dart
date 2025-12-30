import 'package:flex_color_picker/flex_color_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ai_palette_generator/controllers/gradient_favorites_controller.dart';
import 'package:ai_palette_generator/localization/app_local.dart';
import 'package:ai_palette_generator/models/gradient_alignment_type.dart';
import 'package:ai_palette_generator/models/gradient_palette.dart';
import 'package:ai_palette_generator/utils/responsive_utils.dart';

class GradientGeneratorScreen extends ConsumerStatefulWidget {
  final GradientPalette? existingGradient;

  const GradientGeneratorScreen({super.key, this.existingGradient});

  @override
  ConsumerState<GradientGeneratorScreen> createState() =>
      _GradientGeneratorScreenState();
}

class _GradientGeneratorScreenState
    extends ConsumerState<GradientGeneratorScreen> {
  late List<Color> _gradientColors;
  late GradientAlignmentType _alignmentType;
  late String _gradientId;
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _initializeGradient();
  }

  /// Initialize gradient from existing or create new
  void _initializeGradient() {
    if (widget.existingGradient != null) {
      final gradient = widget.existingGradient!;
      _gradientColors = List.from(gradient.colors);
      _alignmentType = gradient.alignmentType;
      _gradientId = gradient.id;
    } else {
      _gradientColors = [Colors.deepPurple, Colors.pinkAccent];
      _alignmentType = GradientAlignmentType.linearLeftRight;
      _gradientId = DateTime.now().millisecondsSinceEpoch.toString();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _checkIfFavorite();
  }

  /// Check if gradient is already in favorites
  void _checkIfFavorite() {
    final isFav = ref
        .read(gradientFavoritesProvider.notifier)
        .isFavorite(_gradientId);
    if (mounted && isFav != _isFavorite) {
      setState(() {
        _isFavorite = isFav;
      });
    }
  }

  /// Toggle favorite status
  void _toggleFavorite() {
    final l10n = AppLocal.of(context);
    final notifier = ref.read(gradientFavoritesProvider.notifier);

    if (_isFavorite) {
      notifier.removeGradient(_gradientId);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.gradientRemovedFromFavorites),
            duration: const Duration(seconds: 2),
          ),
        );
      }
    } else {
      final newGradient = GradientPalette(
        id: _gradientId,
        colors: _gradientColors,
        alignmentType: _alignmentType,
      );
      notifier.addGradient(newGradient);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.gradientSaved),
            duration: const Duration(seconds: 2),
          ),
        );
      }
    }

    setState(() {
      _isFavorite = !_isFavorite;
    });
  }

  /// Copy CSS gradient code to clipboard
  void _copyCssCode() {
    final l10n = AppLocal.of(context);
    final colorsString = _gradientColors
        .map((c) => '#${c.value.toRadixString(16).substring(2).toUpperCase()}')
        .join(', ');
    String cssCode;

    if (_alignmentType == GradientAlignmentType.radial) {
      cssCode = 'background: radial-gradient(circle, $colorsString);';
    } else {
      String direction = 'to right';
      switch (_alignmentType) {
        case GradientAlignmentType.linearTopBottom:
          direction = 'to bottom';
          break;
        case GradientAlignmentType.linearTopLeftBottomRight:
          direction = 'to bottom right';
          break;
        case GradientAlignmentType.linearBottomLeftTopRight:
          direction = 'to top right';
          break;
        case GradientAlignmentType.linearLeftRight:
          direction = 'to right';
          break;
        default:
          direction = 'to right';
      }
      cssCode = 'background: linear-gradient($direction, $colorsString);';
    }

    Clipboard.setData(ClipboardData(text: cssCode));
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.gradientCodeCopied),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  /// Build gradient based on alignment type
  Gradient _buildGradient() {
    switch (_alignmentType) {
      case GradientAlignmentType.radial:
        return RadialGradient(colors: _gradientColors);
      case GradientAlignmentType.linearTopBottom:
        return LinearGradient(
          colors: _gradientColors,
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
      case GradientAlignmentType.linearTopLeftBottomRight:
        return LinearGradient(
          colors: _gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case GradientAlignmentType.linearBottomLeftTopRight:
        return LinearGradient(
          colors: _gradientColors,
          begin: Alignment.bottomLeft,
          end: Alignment.topRight,
        );
      case GradientAlignmentType.linearLeftRight:
        return LinearGradient(
          colors: _gradientColors,
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        );
    }
  }

  /// Get translated alignment label
  String _translateAlignment(GradientAlignmentType type, AppLocal l10n) {
    switch (type) {
      case GradientAlignmentType.radial:
        return l10n.alignRadial;
      case GradientAlignmentType.linearLeftRight:
        return l10n.alignLinearLeftRight;
      case GradientAlignmentType.linearTopBottom:
        return l10n.alignLinearTopBottom;
      case GradientAlignmentType.linearTopLeftBottomRight:
        return l10n.alignLinearTopLeftBottomRight;
      case GradientAlignmentType.linearBottomLeftTopRight:
        return l10n.alignLinearBottomLeftTopRight;
    }
  }

  /// Edit color at given index
  Future<void> _editColor(int index) async {
    final Color newColor = await showColorPickerDialog(
      context,
      _gradientColors[index],
    );
    if (mounted) {
      setState(() {
        final updatedColors = List<Color>.from(_gradientColors);
        updatedColors[index] = newColor;
        _gradientColors = updatedColors;
      });
    }
  }

  /// Add new color to gradient
  Future<void> _addNewColor() async {
    final Color newColor = await showColorPickerDialog(context, Colors.green);
    if (mounted) {
      setState(() {
        _gradientColors = [..._gradientColors, newColor];
      });
    }
  }

  /// Remove color at given index
  void _removeColor(int index) {
    if (_gradientColors.length > 2) {
      setState(() {
        final updatedColors = List<Color>.from(_gradientColors);
        updatedColors.removeAt(index);
        _gradientColors = updatedColors;
      });
    }
  }

  /// Build color box widget
  Widget _buildColorBox(int index, AppLocal l10n) {
    return GestureDetector(
      onTap: () => _editColor(index),
      child: Container(
        width: 60,
        margin: const EdgeInsets.only(right: 8),
        decoration: BoxDecoration(
          color: _gradientColors[index],
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.white30),
        ),
        child: Stack(
          children: [
            // Remove button (visible only if more than 2 colors)
            if (_gradientColors.length > 2)
              Positioned(
                top: -8,
                right: -8,
                child: IconButton(
                  icon: const Icon(
                    Icons.remove_circle,
                    color: Colors.white,
                    size: 20,
                  ),
                  onPressed: () => _removeColor(index),
                  tooltip: l10n.gradientRemoveColor,
                ),
              ),
            // Copy color code button
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: IconButton(
                icon: const Icon(Icons.copy, color: Colors.white, size: 16),
                onPressed: () {
                  final hexCode =
                      '#${_gradientColors[index].value.toRadixString(16).substring(2).toUpperCase()}';
                  Clipboard.setData(ClipboardData(text: hexCode));
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${l10n.copiedMessage}$hexCode'),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                },
                tooltip: l10n.copy,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Build add color button
  Widget _buildAddColorButton() {
    return GestureDetector(
      onTap: _addNewColor,
      child: Container(
        width: 60,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.white38),
        ),
        child: const Icon(Icons.add, color: Colors.white70),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocal.of(context);
    final theme = Theme.of(context);
    final padding = ResponsiveUtils.getResponsivePadding(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.gradientScreenTitle),
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        actions: [
          // Favorite button
          IconButton(
            icon: Icon(
              _isFavorite ? Icons.favorite : Icons.favorite_border,
              color: _isFavorite ? Colors.redAccent : null,
            ),
            tooltip: l10n.gradientSave,
            onPressed: _toggleFavorite,
          ),
          // Copy CSS code button
          IconButton(
            icon: const Icon(Icons.code),
            tooltip: l10n.gradientCopyCode,
            onPressed: _copyCssCode,
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Responsive layout: side by side on large screens, stacked on small
          bool isWideScreen = constraints.maxWidth > 900;

          if (isWideScreen) {
            // Wide screen: gradient preview on left, controls on right
            return Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Container(
                    margin: EdgeInsets.all(padding),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      gradient: _buildGradient(),
                    ),
                  ),
                ),
                Expanded(flex: 1, child: _buildControlPanel(l10n, padding)),
              ],
            );
          } else {
            // Mobile/tablet: gradient preview on top, controls below
            return Column(
              children: [
                Expanded(
                  flex: 2,
                  child: Container(
                    margin: EdgeInsets.all(padding),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      gradient: _buildGradient(),
                    ),
                  ),
                ),
                Expanded(flex: 1, child: _buildControlPanel(l10n, padding)),
              ],
            );
          }
        },
      ),
    );
  }

  /// Build control panel with all gradient controls
  Widget _buildControlPanel(AppLocal l10n, double padding) {
    return Container(
      padding: EdgeInsets.all(padding),
      color: Theme.of(context).cardColor,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Alignment section
            Text(
              l10n.gradientAlignment,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<GradientAlignmentType>(
              value: _alignmentType,
              items: GradientAlignmentType.values.map((type) {
                return DropdownMenuItem(
                  value: type,
                  child: Text(_translateAlignment(type, l10n)),
                );
              }).toList(),
              onChanged: (newValue) {
                if (newValue != null) {
                  setState(() => _alignmentType = newValue);
                }
              },
              decoration: InputDecoration(
                border: const OutlineInputBorder(),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
              ),
              isExpanded: true,
            ),
            const SizedBox(height: 24),

            // Colors section
            Text(
              l10n.gradientColors,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 80,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _gradientColors.length + 1,
                itemBuilder: (context, index) {
                  if (index == _gradientColors.length) {
                    return _buildAddColorButton();
                  }
                  return _buildColorBox(index, l10n);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

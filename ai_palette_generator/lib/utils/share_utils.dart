import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:ai_palette_generator/models/gradient_palette.dart';
import 'package:ai_palette_generator/models/color_palette.dart';
import 'package:ai_palette_generator/utils/color_formatting_utils.dart';

/// Utility class for sharing colors, gradients, and palettes
class ShareUtils {
  /// Share a single color
  static Future<void> shareColor(
    Color color, {
    String? subject,
  }) async {
    final hexColor = ColorFormattingUtils.toHexWithHash(color);
    final rgbColor = ColorFormattingUtils.toRgb(color);

    final text = '''Color Information
━━━━━━━━━━━━━━━━━━━━━━━━━━━
HEX: $hexColor
RGB: $rgbColor
Flutter: ${ColorFormattingUtils.toFlutterCode(color)}

Share via AI Palette Generator''';

    await Share.share(
      text,
      subject: subject ?? 'Share Color - $hexColor',
    );
  }

  /// Share a gradient palette
  static Future<void> shareGradient(
    GradientPalette gradient,
  ) async {
    final colorHexes = gradient.colors
        .map((c) => ColorFormattingUtils.toHexWithHash(c))
        .join(', ');

    final flutterCode = ColorFormattingUtils.toFlutterRadialGradient(
      gradient.colors,
    );

    final text = '''Gradient Colors
━━━━━━━━━━━━━━━━━━━━━━━━━━━
Colors: $colorHexes
Type: ${gradient.alignmentType.toString().split('.').last}

Flutter Code:
$flutterCode

Created with AI Palette Generator''';

    await Share.share(
      text,
      subject: 'Share Gradient - ${gradient.id}',
    );
  }

  /// Share a color palette
  static Future<void> sharePalette(
    ColorPalette palette,
  ) async {
    final colorList = palette.colors
        .asMap()
        .entries
        .map((e) => '${e.key + 1}. ${ColorFormattingUtils.toHexWithHash(e.value)}')
        .join('\n');

    final flutterCode = 'List<Color> paletteColors = [\n${palette.colors.map((c) => '  ${ColorFormattingUtils.toFlutterCode(c)},').join('\n')}\n];';

    final text = '''Color Palette
━━━━━━━━━━━━━━━━━━━━━━━━━━━
$colorList

Flutter Code:
$flutterCode

Created with AI Palette Generator''';

    await Share.share(
      text,
      subject: 'Share Palette - ${palette.id}',
    );
  }

  /// Share multiple colors as JSON
  static Future<void> shareColorsAsJson(
    List<Color> colors,
  ) async {
    final jsonData = {
      'colors': colors
          .map((c) => {
                'hex': ColorFormattingUtils.toHexWithHash(c),
                'rgb': ColorFormattingUtils.toRgb(c),
                'flutter': ColorFormattingUtils.toFlutterCode(c),
              })
          .toList(),
      'count': colors.length,
      'exportedAt': DateTime.now().toIso8601String(),
    };

    final jsonString = _jsonEncode(jsonData);

    final text = '''Color Palette (JSON Format)
━━━━━━━━━━━━━━━━━━━━━━━━━━━
$jsonString

Created with AI Palette Generator''';

    await Share.share(
      text,
      subject: 'Share Colors - ${colors.length} colors',
    );
  }

  /// Simple JSON encoder (fallback for when jsonEncode is not available)
  static String _jsonEncode(dynamic obj) {
    if (obj == null) return 'null';
    if (obj is bool) return obj.toString();
    if (obj is num) return obj.toString();
    if (obj is String) return '"$obj"';
    if (obj is List) {
      final items = obj.map(_jsonEncode).join(',');
      return '[$items]';
    }
    if (obj is Map) {
      final entries = obj.entries
          .map((e) => '"${e.key}":${_jsonEncode(e.value)}')
          .join(',');
      return '{$entries}';
    }
    return '"$obj"';
  }
}

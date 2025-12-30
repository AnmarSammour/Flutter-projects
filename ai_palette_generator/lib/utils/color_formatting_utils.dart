import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Utility class for color formatting and conversion
class ColorFormattingUtils {
  /// Get hex string from Color (without #)
  static String toHex(Color color) {
    return color.value.toRadixString(16).substring(2).toUpperCase();
  }

  /// Get hex string from Color (with #)
  static String toHexWithHash(Color color) {
    return '#${toHex(color)}';
  }

  /// Get RGB string from Color
  static String toRgb(Color color) {
    return 'rgb(${color.red}, ${color.green}, ${color.blue})';
  }

  /// Get RGBA string from Color
  static String toRgba(Color color) {
    final alpha = (color.alpha / 255).toStringAsFixed(2);
    return 'rgba(${color.red}, ${color.green}, ${color.blue}, $alpha)';
  }

  /// Get HSL string from Color
  static String toHsl(Color color) {
    final hsl = _rgbToHsl(color.red, color.green, color.blue);
    return 'hsl(${hsl[0].toInt()}, ${hsl[1].toStringAsFixed(1)}%, ${hsl[2].toStringAsFixed(1)}%)';
  }

  /// Get Flutter Color code
  static String toFlutterCode(Color color) {
    final hex = toHex(color);
    return "Color(0xFF$hex)";
  }

  /// Get CSS linear gradient code
  static String toCssLinearGradient(
    List<Color> colors, {
    String direction = 'to right',
  }) {
    final colorString = colors
        .map((c) => '${toHexWithHash(c)}')
        .join(', ');
    return 'background: linear-gradient($direction, $colorString);';
  }

  /// Get CSS radial gradient code
  static String toCssRadialGradient(List<Color> colors) {
    final colorString = colors
        .map((c) => '${toHexWithHash(c)}')
        .join(', ');
    return 'background: radial-gradient(circle, $colorString);';
  }

  /// Get Flutter Gradient code (linear)
  static String toFlutterLinearGradient(
    List<Color> colors, {
    String begin = 'Alignment.centerLeft',
    String end = 'Alignment.centerRight',
  }) {
    final colorCode = colors.map((c) => toFlutterCode(c)).join(', ');
    return '''LinearGradient(
  colors: [$colorCode],
  begin: $begin,
  end: $end,
)''';
  }

  /// Get Flutter Gradient code (radial)
  static String toFlutterRadialGradient(List<Color> colors) {
    final colorCode = colors.map((c) => toFlutterCode(c)).join(', ');
    return '''RadialGradient(
  colors: [$colorCode],
)''';
  }

  /// Get color brightness (0 = dark, 1 = light)
  static double getBrightness(Color color) {
    return color.computeLuminance();
  }

  /// Get color saturation (0-100)
  static double getSaturation(Color color) {
    final hsl = _rgbToHsl(color.red, color.green, color.blue);
    return hsl[1];
  }

  /// Get color lightness (0-100)
  static double getLightness(Color color) {
    final hsl = _rgbToHsl(color.red, color.green, color.blue);
    return hsl[2];
  }

  /// Convert RGB to HSL
  static List<double> _rgbToHsl(int r, int g, int b) {
    final rNorm = r / 255;
    final gNorm = g / 255;
    final bNorm = b / 255;

    final max = [rNorm, gNorm, bNorm].reduce((a, b) => a > b ? a : b);
    final min = [rNorm, gNorm, bNorm].reduce((a, b) => a < b ? a : b);
    final l = (max + min) / 2;

    double h = 0;
    double s = 0;

    if (max != min) {
      final d = max - min;
      s = l > 0.5 ? d / (2 - max - min) : d / (max + min);

      if (max == rNorm) {
        h = (gNorm - bNorm) / d + (gNorm < bNorm ? 6 : 0);
      } else if (max == gNorm) {
        h = (bNorm - rNorm) / d + 2;
      } else {
        h = (rNorm - gNorm) / d + 4;
      }
      h /= 6;
    }

    return [h * 360, s * 100, l * 100];
  }

  /// Copy color to clipboard with specified format
  static Future<void> copyColorToClipboard(
    Color color,
    String format,
  ) async {
    String colorString;

    switch (format.toLowerCase()) {
      case 'hex':
        colorString = toHexWithHash(color);
        break;
      case 'rgb':
        colorString = toRgb(color);
        break;
      case 'rgba':
        colorString = toRgba(color);
        break;
      case 'hsl':
        colorString = toHsl(color);
        break;
      case 'flutter':
        colorString = toFlutterCode(color);
        break;
      default:
        colorString = toHexWithHash(color);
    }

    await Clipboard.setData(ClipboardData(text: colorString));
  }

  /// Get color information as JSON
  static Map<String, dynamic> getColorInfo(Color color) {
    final hsl = _rgbToHsl(color.red, color.green, color.blue);
    return {
      'hex': toHexWithHash(color),
      'rgb': toRgb(color),
      'rgba': toRgba(color),
      'hsl': toHsl(color),
      'flutter': toFlutterCode(color),
      'red': color.red,
      'green': color.green,
      'blue': color.blue,
      'alpha': color.alpha,
      'brightness': (getBrightness(color) * 100).toStringAsFixed(2),
      'saturation': hsl[1].toStringAsFixed(2),
      'lightness': hsl[2].toStringAsFixed(2),
    };
  }
}

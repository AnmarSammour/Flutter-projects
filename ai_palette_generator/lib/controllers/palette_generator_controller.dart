import 'dart:convert';
import 'package:ai_palette_generator/models/color_palette.dart';
import 'package:ai_palette_generator/models/industry_type.dart';
import 'package:ai_palette_generator/services/ai_palette_service.dart';
import 'package:ai_palette_generator/services/industry_palette_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

/// Provider for managing palette generation with async state
final paletteGeneratorProvider =
    StateNotifierProvider<PaletteGeneratorNotifier, AsyncValue<ColorPalette>>((
      ref,
    ) {
      return PaletteGeneratorNotifier();
    });

class PaletteGeneratorNotifier extends StateNotifier<AsyncValue<ColorPalette>> {
  static const String _colormindApi = 'http://colormind.io/api/';
  static const int _requestTimeout = 30; // seconds

  final AiPaletteService _aiService = AiPaletteService();

  PaletteGeneratorNotifier() : super(const AsyncValue.loading());

  /// Convert RGB list to Color object
  Color _colorFromRgb(List<dynamic> rgb) {
    try {
      return Color.fromARGB(
        255,
        (rgb[0] as int),
        (rgb[1] as int),
        (rgb[2] as int),
      );
    } catch (e) {
      print('Error converting RGB to Color: $e');
      return Colors.grey;
    }
  }

  /// Convert Color object to RGB list
  List<int> _colorToRgb(Color color) {
    return [color.red, color.green, color.blue];
  }

  /// Generate a random color palette from Colormind API
  ///
  /// [count] - Number of colors to generate (2-5)
  Future<void> generateRandomPalette({int count = 5}) async {
    state = const AsyncValue.loading();
    try {
      final url = Uri.parse(_colormindApi);
      final body = json.encode({'model': 'default'});

      final response = await http
          .post(url, body: body, headers: {'Content-Type': 'application/json'})
          .timeout(
            const Duration(seconds: _requestTimeout),
            onTimeout: () => throw Exception('Request timeout'),
          );

      if (response.statusCode == 200) {
        final decodedResponse = json.decode(response.body);
        if (decodedResponse['result'] == null) {
          throw Exception('Invalid API response: missing result field');
        }

        final List<dynamic> colorsRgb = decodedResponse['result'];
        final List<Color> colors = colorsRgb
            .map((rgb) => _colorFromRgb(rgb as List<dynamic>))
            .toList();

        state = AsyncValue.data(
          ColorPalette(
            id: DateTime.now().toIso8601String(),
            colors: colors.take(count).toList(),
          ),
        );
      } else {
        throw Exception(
          'Failed to load palette from Colormind API (Status: ${response.statusCode})',
        );
      }
    } catch (e, stackTrace) {
      print('Error generating random palette: $e');
      state = AsyncValue.error(e, stackTrace);
    }
  }

  /// Generate a color palette based on a base color
  ///
  /// [baseColor] - The primary color to build palette around
  /// [count] - Number of colors to generate (2-5)
  Future<void> generatePaletteFromBase(Color baseColor, {int count = 5}) async {
    state = const AsyncValue.loading();
    try {
      final url = Uri.parse(_colormindApi);
      final input = [_colorToRgb(baseColor), 'N', 'N', 'N', 'N'];
      final body = json.encode({'model': 'default', 'input': input});

      final response = await http
          .post(url, body: body, headers: {'Content-Type': 'application/json'})
          .timeout(
            const Duration(seconds: _requestTimeout),
            onTimeout: () => throw Exception('Request timeout'),
          );

      if (response.statusCode == 200) {
        final decodedResponse = json.decode(response.body);
        if (decodedResponse['result'] == null) {
          throw Exception('Invalid API response: missing result field');
        }

        final List<dynamic> colorsRgb = decodedResponse['result'];
        final List<Color> colors = colorsRgb
            .map((rgb) => _colorFromRgb(rgb as List<dynamic>))
            .toList();

        state = AsyncValue.data(
          ColorPalette(
            id: DateTime.now().toIso8601String(),
            colors: colors.take(count).toList(),
          ),
        );
      } else {
        throw Exception(
          'Failed to load palette from Colormind API (Status: ${response.statusCode})',
        );
      }
    } catch (e, stackTrace) {
      print('Error generating palette from base color: $e');
      state = AsyncValue.error(e, stackTrace);
    }
  }

  /// Generate a color palette for a specific industry type
  ///
  /// [type] - The industry type (islamic, educational, banking, etc)
  void generatePaletteForIndustry(IndustryType type) {
    state = const AsyncValue.loading();
    try {
      final palette = IndustryPaletteService.getPaletteForIndustry(type);
      if (palette.colors.isEmpty) {
        throw Exception('No colors found for industry type: $type');
      }
      state = AsyncValue.data(palette);
    } catch (e, stackTrace) {
      print('Error generating palette for industry: $e');
      state = AsyncValue.error(e, stackTrace);
    }
  }

  /// Generate a color palette from a text description using AI
  ///
  /// [description] - Text description of the desired design
  /// [count] - Number of colors to generate
  /// [languageCode] - Language code for AI (ar or en)
  /// [designContext] - Design context (app, logo, painting, other)
  Future<void> generatePaletteFromText(
    String description, {
    int count = 5,
    String languageCode = 'en',
    String designContext = 'other',
  }) async {
    if (description.trim().isEmpty) {
      // Generate random palette if description is empty
      await generateRandomPalette(count: count);
      return;
    }

    state = const AsyncValue.loading();
    try {
      final List<dynamic> analysisResult = await _aiService
          .getPaletteFromDescription(
            description: description,
            colorCount: count,
            languageCode: languageCode,
            designContext: designContext,
          );

      if (analysisResult.isEmpty) {
        throw Exception('No colors generated from AI analysis');
      }

      final List<Color> colors = analysisResult
          .map((e) => (e as dynamic).color as Color)
          .toList();

      state = AsyncValue.data(
        ColorPalette(
          id: DateTime.now().toIso8601String(),
          colors: colors,
          name: description,
        ),
      );
    } catch (e, stackTrace) {
      print('Error generating palette from text: $e');
      state = AsyncValue.error(e, stackTrace);
    }
  }

  /// Reset the palette generator to initial loading state
  void reset() {
    state = const AsyncValue.loading();
  }

  /// Get the current palette if available
  ColorPalette? getCurrentPalette() {
    return state.whenData((palette) => palette).value;
  }
}

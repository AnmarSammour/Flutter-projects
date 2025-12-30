import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:ai_palette_generator/models/color_palette.dart';

/// Provider for managing color palette favorites
final favoritesProvider =
    StateNotifierProvider<FavoritesNotifier, List<ColorPalette>>((ref) {
  return FavoritesNotifier();
});

class FavoritesNotifier extends StateNotifier<List<ColorPalette>> {
  static const String _boxName = 'palettes_box';
  late final Box<ColorPalette> _favoritesBox;

  FavoritesNotifier() : super([]) {
    _initializeBox();
  }

  /// Initialize Hive box for storing palettes
  Future<void> _initializeBox() async {
    try {
      _favoritesBox = Hive.box<ColorPalette>(_boxName);
      _loadFavorites();
    } catch (e) {
      print('Error initializing favorites box: $e');
      state = [];
    }
  }

  /// Load all favorites from storage and sort by date (newest first)
  void _loadFavorites() {
    try {
      final favorites = _favoritesBox.values.toList();
      // Sort by ID (timestamp) in descending order - newest first
      favorites.sort((a, b) => b.id.compareTo(a.id));
      state = favorites;
    } catch (e) {
      print('Error loading favorites: $e');
      state = [];
    }
  }

  /// Add a new palette to favorites
  ///
  /// Returns true if successful, false otherwise
  Future<bool> addPalette(ColorPalette palette) async {
    try {
      // Check if already exists
      if (_favoritesBox.containsKey(palette.id)) {
        print('Palette already exists in favorites');
        return false;
      }

      await _favoritesBox.put(palette.id, palette);
      _loadFavorites();
      return true;
    } catch (e) {
      print('Error adding palette to favorites: $e');
      return false;
    }
  }

  /// Remove a palette from favorites
  ///
  /// Returns true if successful, false otherwise
  Future<bool> removePalette(String paletteId) async {
    try {
      if (!_favoritesBox.containsKey(paletteId)) {
        print('Palette not found in favorites');
        return false;
      }

      await _favoritesBox.delete(paletteId);
      _loadFavorites();
      return true;
    } catch (e) {
      print('Error removing palette from favorites: $e');
      return false;
    }
  }

  /// Check if a palette is in favorites
  bool isFavorite(String paletteId) {
    try {
      return _favoritesBox.containsKey(paletteId);
    } catch (e) {
      print('Error checking if palette is favorite: $e');
      return false;
    }
  }

  /// Get a specific palette by ID
  ColorPalette? getPalette(String paletteId) {
    try {
      return _favoritesBox.get(paletteId);
    } catch (e) {
      print('Error getting palette: $e');
      return null;
    }
  }

  /// Clear all favorites
  ///
  /// Returns true if successful, false otherwise
  Future<bool> clearAll() async {
    try {
      await _favoritesBox.clear();
      state = [];
      return true;
    } catch (e) {
      print('Error clearing favorites: $e');
      return false;
    }
  }

  /// Get the total count of favorites
  int get favoritesCount => _favoritesBox.length;
}
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:ai_palette_generator/models/gradient_palette.dart';

/// Provider for managing gradient palette favorites
final gradientFavoritesProvider =
    StateNotifierProvider<GradientFavoritesNotifier, List<GradientPalette>>((
      ref,
    ) {
      return GradientFavoritesNotifier();
    });

class GradientFavoritesNotifier extends StateNotifier<List<GradientPalette>> {
  static const String _boxName = 'gradients_box';
  late final Box<GradientPalette> _box;

  GradientFavoritesNotifier() : super([]) {
    _initializeBox();
  }

  /// Initialize Hive box for storing gradient palettes
  Future<void> _initializeBox() async {
    try {
      _box = Hive.box<GradientPalette>(_boxName);
      _loadFavorites();
    } catch (e) {
      print('Error initializing gradient favorites box: $e');
      state = [];
    }
  }

  /// Load all gradient favorites from storage and sort by date (newest first)
  void _loadFavorites() {
    try {
      final favorites = _box.values.toList();
      // Sort by ID (timestamp) in descending order - newest first
      favorites.sort((a, b) => b.id.compareTo(a.id));
      state = favorites;
    } catch (e) {
      print('Error loading gradient favorites: $e');
      state = [];
    }
  }

  /// Add a new gradient to favorites
  ///
  /// Returns true if successful, false otherwise
  Future<bool> addGradient(GradientPalette gradient) async {
    try {
      // Check if already exists
      if (_box.containsKey(gradient.id)) {
        print('Gradient already exists in favorites');
        return false;
      }

      await _box.put(gradient.id, gradient);
      _loadFavorites();
      return true;
    } catch (e) {
      print('Error adding gradient to favorites: $e');
      return false;
    }
  }

  /// Remove a gradient from favorites
  ///
  /// Returns true if successful, false otherwise
  Future<bool> removeGradient(String gradientId) async {
    try {
      if (!_box.containsKey(gradientId)) {
        print('Gradient not found in favorites');
        return false;
      }

      await _box.delete(gradientId);
      _loadFavorites();
      return true;
    } catch (e) {
      print('Error removing gradient from favorites: $e');
      return false;
    }
  }

  /// Check if a gradient is in favorites
  bool isFavorite(String gradientId) {
    try {
      return _box.containsKey(gradientId);
    } catch (e) {
      print('Error checking if gradient is favorite: $e');
      return false;
    }
  }

  /// Get a specific gradient by ID
  GradientPalette? getGradient(String gradientId) {
    try {
      return _box.get(gradientId);
    } catch (e) {
      print('Error getting gradient: $e');
      return null;
    }
  }

  /// Clear all gradient favorites
  ///
  /// Returns true if successful, false otherwise
  Future<bool> clearAll() async {
    try {
      await _box.clear();
      state = [];
      return true;
    } catch (e) {
      print('Error clearing gradient favorites: $e');
      return false;
    }
  }

  /// Get the total count of gradient favorites
  int get favoritesCount => _box.length;
}

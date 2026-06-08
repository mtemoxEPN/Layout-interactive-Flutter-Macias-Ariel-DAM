import 'package:flutter/material.dart';

class FavoritesManager {
  static final ValueNotifier<Set<String>> favoriteIds = ValueNotifier<Set<String>>({});

  static void toggleFavorite(String id) {
    final currentFavorites = Set<String>.from(favoriteIds.value);
    if (currentFavorites.contains(id)) {
      currentFavorites.remove(id);
    } else {
      currentFavorites.add(id);
    }
    favoriteIds.value = currentFavorites;
  }

  static bool isFavorite(String id) {
    return favoriteIds.value.contains(id);
  }
}

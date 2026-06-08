import 'package:flutter/material.dart';
import '../data/favorites_manager.dart';

// ---------------------------------------------------------
// TUTORIAL 2: INTERACTIVIDAD (Stateful Widgets)
// Usamos un StatefulWidget en lugar de StatelessWidget porque este
// widget "cambia o reacciona" cuando el usuario lo toca (cambia el ícono y número).
// ---------------------------------------------------------
class FavoriteWidget extends StatefulWidget {
  final int initialCount;
  final String siteId;

  const FavoriteWidget({
    super.key,
    required this.siteId,
    this.initialCount = 41,
  });

  @override
  State<FavoriteWidget> createState() => _FavoriteWidgetState();
}

class _FavoriteWidgetState extends State<FavoriteWidget> {
  late int _favoriteCount;

  @override
  void initState() {
    super.initState();
    _favoriteCount = widget.initialCount;
  }

  // La función que se ejecuta al presionar el botón
  void _toggleFavorite() {
    // ---------------------------------------------------------
    // CONCEPTO CLAVE DEL TUTORIAL: setState()
    // Llamar a setState le avisa a Flutter que la data mutó
    // y que debe volver a dibujar ESTE pedacito de la pantalla.
    // ---------------------------------------------------------
    setState(() {
      if (FavoritesManager.isFavorite(widget.siteId)) {
        _favoriteCount -= 1;
      } else {
        _favoriteCount += 1;
      }
      FavoritesManager.toggleFavorite(widget.siteId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(0),
          child: ValueListenableBuilder<Set<String>>(
            valueListenable: FavoritesManager.favoriteIds,
            builder: (context, favorites, child) {
              final isFavorited = favorites.contains(widget.siteId);
              return IconButton(
                padding: const EdgeInsets.all(0),
                alignment: Alignment.center,
                icon: (isFavorited
                    ? const Icon(Icons.favorite)
                    : const Icon(Icons.favorite_border)),
                color: const Color(0xFFDF3A93),
                onPressed: _toggleFavorite,
              );
            },
          ),
        ),
        SizedBox(
          width: 25,
          child: Text(
            '$_favoriteCount',
            style: const TextStyle(color: Colors.white70),
          ),
        ),
      ],
    );
  }
}

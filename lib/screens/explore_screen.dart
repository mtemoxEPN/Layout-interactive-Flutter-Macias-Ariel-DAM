import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/tourist_site.dart';
import '../data/sites_data.dart';
import 'detail_screen.dart';
import '../data/favorites_manager.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final PageController _pageController = PageController();
  int _currentCategoryIndex = 0;
  int _currentBottomNavIndex = 0;
  final List<String> _categories = ['Todos', 'Andes', 'Costa', 'Amazonía', 'Islas'];

  @override
  void initState() {
    super.initState();
    // Escuchar cambios en los favoritos para actualizar la vista de la lista
    FavoritesManager.favoriteIds.addListener(_onFavoritesChanged);
  }

  @override
  void dispose() {
    FavoritesManager.favoriteIds.removeListener(_onFavoritesChanged);
    super.dispose();
  }

  void _onFavoritesChanged() {
    if (_currentBottomNavIndex == 1) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF151121),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.white.withOpacity(0.05),
        elevation: 0,
        title: Text(
          _currentBottomNavIndex == 1 ? 'FAVORITOS' : 'ECUADOR',
          style: GoogleFonts.anybody(
            textStyle: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w700,
              letterSpacing: -1,
              color: Color(0xFFE7DFF7),
            ),
          ),
        ),
        centerTitle: true,
        leading: _currentBottomNavIndex == 0 ? IconButton(
          icon: const Icon(Icons.menu, color: Colors.white70),
          onPressed: () {},
        ) : null,
        actions: _currentBottomNavIndex == 0 ? [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white70),
            onPressed: () {},
          ),
        ] : null,
        bottom: _currentBottomNavIndex == 0 ? PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child: Container(
            color: const Color(0xFF0A090F).withOpacity(0.4),
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemBuilder: (context, index) {
                final isSelected = _currentCategoryIndex == index;
                return Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isSelected ? const Color(0xFFFFD27B) : Colors.transparent,
                      foregroundColor: isSelected ? const Color(0xFF0A090F) : Colors.white70,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: BorderSide(
                          color: isSelected ? Colors.transparent : Colors.white.withOpacity(0.2),
                        ),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                    ),
                    onPressed: () {
                      setState(() {
                        _currentCategoryIndex = index;
                        if (_pageController.hasClients) {
                          _pageController.jumpToPage(0);
                        }
                      });
                    },
                    child: Text(
                      _categories[index],
                      style: GoogleFonts.anybody(fontWeight: FontWeight.w700),
                    ),
                  ),
                );
              },
            ),
          ),
        ) : null,
      ),
      body: _buildBody(),
      bottomNavigationBar: Container(
        color: const Color(0xFF0A090F).withOpacity(0.8),
        child: BottomNavigationBar(
          backgroundColor: Colors.transparent,
          type: BottomNavigationBarType.fixed,
          currentIndex: _currentBottomNavIndex,
          onTap: (index) {
            setState(() {
              _currentBottomNavIndex = index;
            });
          },
          selectedItemColor: const Color(0xFFFFD27B),
          unselectedItemColor: Colors.white54,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          selectedLabelStyle: GoogleFonts.jetBrainsMono(fontSize: 10),
          unselectedLabelStyle: GoogleFonts.jetBrainsMono(fontSize: 10),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Explorar'),
            BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favoritos'),
            BottomNavigationBarItem(icon: Icon(Icons.map), label: 'Mapa'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
          ],
        ),
      ),
    );
  }

  Widget _buildBody() {
    if (_currentBottomNavIndex == 1) {
      // Pantalla de Favoritos
      final favoriteSites = touristSites.where((site) => FavoritesManager.isFavorite(site.id)).toList();
      if (favoriteSites.isEmpty) {
        return const Center(child: Text("Aún no tienes favoritos", style: TextStyle(color: Colors.white70)));
      }
      return ListView.builder(
        padding: const EdgeInsets.only(top: 100, bottom: 20),
        itemCount: favoriteSites.length,
        itemBuilder: (context, index) {
          final site = favoriteSites[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage(site.imageUrl),
            ),
            title: Text(site.name, style: const TextStyle(color: Colors.white)),
            subtitle: Text(site.location, style: const TextStyle(color: Colors.white54)),
            trailing: IconButton(
              icon: const Icon(Icons.favorite, color: Color(0xFFDF3A93)),
              onPressed: () {
                FavoritesManager.toggleFavorite(site.id);
              },
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailScreen(site: site),
                ),
              );
            },
          );
        },
      );
    }

    // Pantalla Principal (Explorar)
    final filteredSites = _currentCategoryIndex == 0
        ? touristSites
        : touristSites.where((site) => site.category == _categories[_currentCategoryIndex]).toList();

    if (filteredSites.isEmpty) {
      return const Center(child: Text("No se encontraron sitios", style: TextStyle(color: Colors.white)));
    }

    return PageView.builder(
      controller: _pageController,
      scrollDirection: Axis.vertical,
      itemCount: filteredSites.length,
      itemBuilder: (context, index) {
        final site = filteredSites[index];
        return Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              site.imageUrl,
              fit: BoxFit.cover,
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    const Color(0xFF0A090F).withOpacity(0.9),
                    const Color(0xFF0A090F).withOpacity(0.4),
                    Colors.transparent,
                  ],
                  stops: const [0.0, 0.3, 0.6],
                ),
              ),
            ),
            Positioned(
              bottom: 100,
              left: 24,
              right: 24,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    site.subTitle.toUpperCase(),
                    style: GoogleFonts.jetBrainsMono(
                      textStyle: const TextStyle(
                        color: Color(0xFFDF3A93),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    site.name,
                    style: GoogleFonts.anybody(
                      textStyle: const TextStyle(
                        color: Color(0xFFE7DFF7),
                        fontSize: 48,
                        fontWeight: FontWeight.w900,
                        height: 1.1,
                        letterSpacing: -1,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    site.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.hankenGrotesk(
                      textStyle: TextStyle(
                        color: const Color(0xFFE7DFF7).withOpacity(0.8),
                        fontSize: 18,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFFE7DFF7),
                          side: const BorderSide(color: Colors.white, width: 2),
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DetailScreen(site: site),
                            ),
                          );
                        },
                        child: Text(
                          'VER DETALLES',
                          style: GoogleFonts.anybody(
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      // Corazón interactivo en la pantalla principal usando ValueListenableBuilder
                      ValueListenableBuilder<Set<String>>(
                        valueListenable: FavoritesManager.favoriteIds,
                        builder: (context, favorites, child) {
                          final isFav = favorites.contains(site.id);
                          return IconButton(
                            iconSize: 32,
                            icon: Icon(
                              isFav ? Icons.favorite : Icons.favorite_border,
                              color: const Color(0xFFDF3A93),
                            ),
                            onPressed: () {
                              FavoritesManager.toggleFavorite(site.id);
                            },
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:ui';
import '../models/tourist_site.dart';
import '../widgets/title_section.dart';
import '../widgets/button_section.dart';
import '../widgets/text_section.dart';
import '../data/favorites_manager.dart';

class DetailScreen extends StatelessWidget {
  final TouristSite site;

  const DetailScreen({super.key, required this.site});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF151121),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFFFFD27B), size: 28),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          site.name.toUpperCase(),
          style: GoogleFonts.anybody(
            textStyle: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFFE7DFF7),
              letterSpacing: -0.5,
            ),
          ),
        ),
        centerTitle: true,
        actions: [
          ValueListenableBuilder<Set<String>>(
            valueListenable: FavoritesManager.favoriteIds,
            builder: (context, favorites, child) {
              final isFav = favorites.contains(site.id);
              return IconButton(
                icon: Icon(
                  isFav ? Icons.favorite : Icons.favorite_border,
                  color: const Color(0xFFDF3A93),
                  size: 28,
                ),
                onPressed: () {
                  FavoritesManager.toggleFavorite(site.id);
                },
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Image.asset(
                  site.imageUrl,
                  width: double.infinity,
                  height: 530,
                  fit: BoxFit.cover,
                ),
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          const Color(0xFF0A090F).withOpacity(0.9),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 60,
                  left: 24,
                  right: 24,
                  child: Text(
                    site.name.toUpperCase(),
                    style: GoogleFonts.anybody(
                      textStyle: const TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFFE7DFF7),
                        letterSpacing: -1,
                        height: 1.1,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            
            Transform.translate(
              offset: const Offset(0, -40),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 24),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white.withOpacity(0.15)),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 20.0, sigmaY: 20.0),
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            site.subTitle.toUpperCase(),
                            style: GoogleFonts.jetBrainsMono(
                              textStyle: const TextStyle(
                                color: Color(0xFFFFD27B),
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.5,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          
                          // ---------------------------------------------------------
                          // TUTORIAL 1: LAYOUT (Diseño de interfaz)
                          // Aplicando la regla de "Separación en Widgets".
                          // En lugar de hacer todo el código en esta clase, agrupamos la UI
                          // en TitleSection, TextSection y ButtonSection.
                          // ---------------------------------------------------------
                          
                          TitleSection(
                            name: 'Evolución Viva',
                            location: site.location,
                            siteId: site.id,
                          ),

                          // TextSection utiliza Padding para separar el texto de los bordes.
                          TextSection(description: site.description),

                          // ButtonSection utiliza una fila (Row) con un MainAxisAlignment.spaceEvenly
                          // para distribuir los botones, y cada botón usa una columna (Column) para el ícono y texto.
                          const ButtonSection(),
                          
                          const SizedBox(height: 16),
                          
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFFFD27B),
                                foregroundColor: const Color(0xFF0A090F),
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                              onPressed: () {},
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'DESCUBRIR TOURS',
                                    style: GoogleFonts.anybody(
                                      textStyle: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 1,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  const Icon(Icons.arrow_forward, size: 20),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

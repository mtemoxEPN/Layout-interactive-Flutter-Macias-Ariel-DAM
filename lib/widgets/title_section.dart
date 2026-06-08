import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'favorite_widget.dart';

class TitleSection extends StatelessWidget {
  const TitleSection({super.key, required this.name, required this.location, required this.siteId});

  final String name;
  final String location;
  final String siteId;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: GoogleFonts.anybody(
                    textStyle: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFE7DFF7),
                      height: 1.2,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  location,
                  style: GoogleFonts.hankenGrotesk(
                    textStyle: const TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
          ),
          FavoriteWidget(siteId: siteId, initialCount: 41),
        ],
      ),
    );
  }
}

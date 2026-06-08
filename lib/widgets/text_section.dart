import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TextSection extends StatelessWidget {
  const TextSection({super.key, required this.description});

  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Text(
        description,
        style: GoogleFonts.hankenGrotesk(
          textStyle: TextStyle(
            color: const Color(0xFFE7DFF7).withOpacity(0.8),
            fontSize: 16,
            height: 1.5,
          ),
        ),
        softWrap: true,
      ),
    );
  }
}

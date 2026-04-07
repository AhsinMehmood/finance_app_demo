import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class WatchlistSection extends StatelessWidget {
  const WatchlistSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Your Watchlist',
              style: GoogleFonts.outfit(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFFFE02D),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                   Text(
                    'Edit',
                    style: GoogleFonts.outfit(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(Icons.edit_outlined, size: 14, color: Colors.black),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        _buildWatchlistItem(
          'Amazon',
          '2/3/2026',
          '\$218.94',
          '+0.45%',
          true,
          'https://upload.wikimedia.org/wikipedia/commons/4/4a/Amazon_icon.svg',
        ),
        const SizedBox(height: 16),
        _buildWatchlistItem(
          'Google',
          '3/3/2026',
          '\$142.12',
          '-0.12%',
          false,
          'https://upload.wikimedia.org/wikipedia/commons/c/c1/Google_%22G%22_logo.svg',
        ),
      ],
    );
  }

  Widget _buildWatchlistItem(
    String name,
    String date,
    String price,
    String change,
    bool isPositive,
    String logoUrl,
  ) {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.grey.withOpacity(0.1)),
          ),
          child: Center(
            child: Text(
              name[0], // Placeholder for logo
              style: GoogleFonts.outfit(
                fontWeight: FontWeight.bold,
                color: Colors.black54,
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: GoogleFonts.outfit(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
            Text(
              date,
              style: GoogleFonts.outfit(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),
        const Spacer(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              price,
              style: GoogleFonts.outfit(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
            Text(
              change,
              style: GoogleFonts.outfit(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: isPositive ? const Color(0xFF4CAF50) : const Color(0xFFF44336),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

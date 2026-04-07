import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CalendarStrip extends StatelessWidget {
  const CalendarStrip({super.key});

  @override
  Widget build(BuildContext context) {
    final dates = [
      {'day': '13', 'weekday': 'S'},
      {'day': '14', 'weekday': 'S'},
      {'day': '15', 'weekday': 'M'},
      {'day': '16', 'weekday': 'T'},
      {'day': '17', 'weekday': 'W'},
      {'day': '18', 'weekday': 'T'},
      {'day': '19', 'weekday': 'F'},
      {'day': '20', 'weekday': 'S'},
      {'day': '21', 'weekday': 'S'},
    ];

    return SizedBox(
      height: 90,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: dates.length,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemBuilder: (context, index) {
          final date = dates[index];
          final isSelected = date['day'] == '17';
          return Container(
            width: 50,
            margin: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              color: isSelected ? Colors.black : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  date['day']!,
                  style: GoogleFonts.outfit(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: isSelected ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  date['weekday']!,
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: isSelected ? Colors.white70 : Colors.grey,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

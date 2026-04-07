import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomDateTimePicker extends StatelessWidget {
  const CustomDateTimePicker({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Picker UI (Stylized)
        Container(
          height: 180,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Date Column
              _buildPickerColumn(['Sun 8 Sep', 'Today', 'Tue 10 Sep'], 1),
              const SizedBox(width: 24),
              // Hour Column
              _buildPickerColumn(['8', '9', '10'], 1),
              const SizedBox(width: 8),
              // Minute Column
              _buildPickerColumn(['40', '41', '42'], 1),
              const SizedBox(width: 16),
              // AM/PM Column
              _buildPickerColumn(['am', 'pm', ' '], 1),
            ],
          ),
        ),
        const SizedBox(height: 32),
        TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 0.0, end: 1.0),
          duration: const Duration(seconds: 3),
          builder: (context, value, child) {
            return Container(
              height: 60,
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  colors: const [
                    Color(0xFFFFD1D1),
                    Color(0xFFFFFFFF),
                    Color(0xFFFEF9C3),
                  ],
                  stops: [0.0, value, 1.0],
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '6:10 PM + 06 dropoff time',
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    Text(
                      'About 45 min ride',
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        color: Colors.grey[500],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildPickerColumn(List<String> items, int selectedIndex) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: items.asMap().entries.map((entry) {
          final index = entry.key;
          final text = entry.value;
          final isSelected = index == selectedIndex;

          return Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(
                fontSize: isSelected ? 20 : 16,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
                color: isSelected ? Colors.black : Colors.grey[400],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

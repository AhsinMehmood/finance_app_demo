import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_theme.dart';

class TimelineView extends StatelessWidget {
  const TimelineView({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Stack(
        children: [
          // Time Markers Column (Background)
          ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 24),
            itemCount: 8,
            itemBuilder: (context, index) {
              final hour = index + 6;
              return Container(
                height: 100,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 50,
                      child: Text(
                        '$hour:00',
                        style: GoogleFonts.outfit(
                          fontSize: 12,
                          color: Colors.grey[400],
                        ),
                      ),
                    ),
                    Expanded(
                      child: Divider(color: Colors.grey[100], thickness: 1),
                    ),
                  ],
                ),
              );
            },
          ),
          // Vertical Progress Line
          Positioned(
            left: 140,
            top: 0,
            bottom: 0,
            child: Container(width: 1, color: Colors.grey[300]),
          ),
          // Current Time Indicator
          Positioned(
            left: 140,
            top: 320, // Example position
            child: Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: Colors.black,
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            left: 110,
            top: 335,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              color: Colors.black,
              child: Text(
                '9:20 AM',
                style: GoogleFonts.outfit(
                  fontSize: 10,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          // Task Blocks
          Positioned(
            top: 400,
            left: 60,
            right: 16,
            child: _buildTaskBlock(
              title: 'Finance Web page',
              status: 'Working',
              color: AppTheme.primaryColor,
              textColor: Colors.black,
            ),
          ),
          Positioned(
            top: 520,
            left: 100,
            right: 40,
            child: _buildTaskBlock(
              title: 'Wireframes',
              subTitle: 'Starts soon at 9:30 AM',
              status: 'Pending',
              color: Colors.white,
              textColor: Colors.black,
              hasBorder: true,
            ),
          ),
          Positioned(
            top: 700,
            left: 30,
            right: 80,
            child: _buildTaskBlock(
              title: 'Mobile App',
              status: 'On Hold',
              color: Colors.black,
              textColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTaskBlock({
    required String title,
    String? subTitle,
    required String status,
    required Color color,
    required Color textColor,
    bool hasBorder = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        border: hasBorder ? Border.all(color: Colors.grey[200]!) : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.outfit(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
              if (subTitle != null)
                Text(
                  subTitle,
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    color: textColor.withOpacity(0.7),
                  ),
                ),
            ],
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: textColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              status,
              style: GoogleFonts.outfit(
                fontSize: 10,
                color: textColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

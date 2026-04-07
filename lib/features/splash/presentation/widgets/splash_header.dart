import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_theme.dart';

class SplashHeader extends StatelessWidget {
  const SplashHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 64.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeadlineText('MANAGE'),
          _buildHeadlineText('YOUR'),
          _buildTasksText(),
          _buildHeadlineText('EASILY'),
        ],
      ),
    );
  }

  Widget _buildHeadlineText(String text) {
    return Text(
      text,
      style: GoogleFonts.orbitron(
        fontSize: 56,
        fontWeight: FontWeight.w900,
        color: Colors.white,
        height: 1.0,
        letterSpacing: -4,
      ),
    );
  }

  Widget _buildTasksText() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'TASKS',
          style: GoogleFonts.orbitron(
            fontSize: 56,
            fontWeight: FontWeight.w900,
            color: AppTheme.primaryColor,
            height: 1.0,
            letterSpacing: -4,
          ),
        ),
        // Hand-drawn underline effect
        Container(
          width: 250,
          height: 3,
          margin: const EdgeInsets.only(top: 4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ],
    );
  }
}

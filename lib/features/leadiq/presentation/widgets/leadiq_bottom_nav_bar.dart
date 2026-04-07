import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LeadiqBottomNavBar extends StatelessWidget {
  const LeadiqBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: true,
      left: false,
      right: false,
      top: false,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Colors.grey[100]!, width: 1)),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _NavBarItem(icon: Icons.home, label: 'Home', isSelected: true),
            _NavBarItem(icon: Icons.group_outlined, label: 'Leads'),
            _NavBarItem(icon: Icons.task_outlined, label: 'Tasks'),
            _NavBarItem(icon: Icons.analytics_outlined, label: 'Analytics'),
            _NavBarItem(icon: Icons.person_outline, label: 'Profile'),
          ],
        ),
      ),
    );
  }
}

class _NavBarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;

  const _NavBarItem({
    required this.icon,
    required this.label,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isSelected ? const Color(0xFF0052FF) : Colors.black38,
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.outfit(
              fontSize: 10,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              color: isSelected ? const Color(0xFF0052FF) : Colors.black38,
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../../../splash/presentation/widgets/splash_logo.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Star Logo
          const SplashLogo(),

          // Menu Button (Grid icon)
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.withOpacity(0.1)),
            ),
            child: const Icon(
              Icons.grid_view_rounded,
              color: Colors.black54,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }
}

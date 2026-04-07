import 'package:flutter/material.dart';

class SplashDecorativeBars extends StatelessWidget {
  const SplashDecorativeBars({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 420,
      width: double.infinity,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // Vertical "Pleated" Bars
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(
              22,
              (index) => Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 0.5),
                  height: 280 + (index % 2 == 0 ? 40.0 : 20.0), // Alternating ridge height
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        const Color(0xFFE0E0E0).withOpacity(index % 2 == 0 ? 0.05 : 0.02),
                        const Color(0xFFD0D0D0).withOpacity(index % 2 == 0 ? 0.15 : 0.10),
                      ],
                    ),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(12),
                      topRight: Radius.circular(12),
                    ),
                  ),
                ),
              ),
            ),
          ),
          
          // Outer Soft Glow
          Positioned(
            bottom: -100,
            child: Container(
              width: MediaQuery.of(context).size.width * 1.2,
              height: 350,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFFFFE02D).withOpacity(0.35),
                    const Color(0xFFFFE02D).withOpacity(0.15),
                    Colors.transparent,
                  ],
                  stops: const [0.0, 0.5, 1.0],
                ),
              ),
            ),
          ),

          // Intense Inner Glow at the very bottom
          Positioned(
            bottom: -40,
            child: Container(
              width: MediaQuery.of(context).size.width * 0.8,
              height: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFFFFE02D).withOpacity(0.6),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

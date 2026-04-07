import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../booking_state.dart';
import 'ride_option_card.dart';
import 'custom_date_picker.dart';
import 'animated_route_map.dart';

class BookingBottomSheet extends StatelessWidget {
  final BookingController controller;

  const BookingBottomSheet({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return _AnimatedBottomSheet(
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 400),
        transitionBuilder: (Widget child, Animation<double> animation) {
          final offsetAnimation = Tween<Offset>(
            begin: const Offset(1.0, 0.0),
            end: Offset.zero,
          ).animate(CurvedAnimation(parent: animation, curve: Curves.easeInOut));
          
          return SlideTransition(
            position: offsetAnimation,
            child: FadeTransition(opacity: animation, child: child),
          );
        },
        child: _buildContentByStep(context),
      ),
    );
  }

  Widget _buildContentByStep(BuildContext context) {
    switch (controller.currentStep) {
      case BookingStep.pickup:
        return _PickupContent(key: const ValueKey('pickup'), controller: controller);
      case BookingStep.schedule:
        return _ScheduleContent(key: const ValueKey('schedule'), controller: controller);
      case BookingStep.chooseRide:
        return _ChooseRideContent(key: const ValueKey('chooseRide'), controller: controller);
      case BookingStep.confirmed:
        return _ConfirmedContent(key: const ValueKey('confirmed'), controller: controller);
    }
  }
}

class _AnimatedBottomSheet extends StatelessWidget {
  final Widget child;
  const _AnimatedBottomSheet({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(32),
          topRight: Radius.circular(32),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 20,
            spreadRadius: 5,
          )
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 12),
          // Handle
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.black12,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 24),
          child,
        ],
      ),
    );
  }
}

class _PickupContent extends StatelessWidget {
  final BookingController controller;
  const _PickupContent({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Select a pickup point',
            style: GoogleFonts.outfit(fontSize: 14, color: Colors.grey[600]),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                controller.pickupAddress,
                style: GoogleFonts.outfit(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Search',
                  style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w600),
                ),
              )
            ],
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.black12),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  backgroundColor: Colors.black,
                  radius: 12,
                  child: Text('P', style: TextStyle(color: Colors.white, fontSize: 12)),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    '3517 W. Gray St. Utica, Pennsylvania 57867',
                    style: GoogleFonts.outfit(fontSize: 15),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => controller.nextStep(),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1E1E1E),
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 56),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              elevation: 0,
            ),
            child: Text('Confirm Pickup', style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w600)),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _ScheduleContent extends StatelessWidget {
  final BookingController controller;
  const _ScheduleContent({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
      child: Column(
        children: [
          Text(
            'Schedule your ride',
            style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Text(
            'Book in advance, stick to your schedule',
            style: GoogleFonts.outfit(fontSize: 14, color: Colors.grey[600]),
          ),
          const SizedBox(height: 24),
          // Custom Date Picker Placeholder
          const CustomDateTimePicker(),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () => controller.nextStep(),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1E1E1E),
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 56),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              elevation: 0,
            ),
            child: Text('Next', style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w600)),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _ChooseRideContent extends StatelessWidget {
  final BookingController controller;
  const _ChooseRideContent({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Choose a ride',
          style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 16),
        const Divider(),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               Text(
                'Recommended',
                style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.grey[600]),
              ),
              const SizedBox(height: 8),
              RideOptionCard(
                title: 'Zeova X',
                subtitle: 'Pickup tomorrow at 9:41 pm',
                price: '\$31.99',
                isSelected: controller.selectedRide == 'Zeova X',
                onTap: () => controller.confirmRide('Zeova X'),
              ),
              RideOptionCard(
                title: 'Zeova Premier',
                subtitle: '12:30 pm • 3 min away',
                price: '\$49.99',
                isSelected: controller.selectedRide == 'Zeova Premier',
                onTap: () => controller.confirmRide('Zeova Premier'),
              ),
              RideOptionCard(
                title: 'Zeova XL',
                subtitle: '12:30 pm • 4 min away',
                price: '\$39.99',
                oldPrice: '\$45.56',
                isSelected: controller.selectedRide == 'Zeova XL',
                onTap: () => controller.confirmRide('Zeova XL'),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
          child: ElevatedButton(
            onPressed: () => controller.confirmRide(controller.selectedRide ?? 'Zeova X'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1E1E1E),
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 56),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              elevation: 0,
            ),
            child: Text('Reserve Comfort ${controller.selectedRide}', style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w600)),
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}

class _ConfirmedContent extends StatelessWidget {
  final BookingController controller;
  const _ConfirmedContent({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Your reservation is \nconfirmed',
                style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.w700),
              ),
              IconButton(
                onPressed: () => controller.reset(),
                icon: const Icon(Icons.close),
                style: IconButton.styleFrom(backgroundColor: Colors.grey[100]),
              )
            ],
          ),
          const SizedBox(height: 24),
          // Small Animated Map Preview
          SizedBox(
            height: 180,
            width: double.infinity,
            child: AnimatedRouteMap(controller: controller),
          ),
          const SizedBox(height: 24),
          Text(
            'Today, Feb 2, 2026',
            style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          Text(
            'Pickup at 9:41 pm',
            style: GoogleFonts.outfit(fontSize: 14, color: Colors.grey[600]),
          ),
          const SizedBox(height: 8),
          Text(
            '${controller.selectedRide} \$31.99',
            style: GoogleFonts.outfit(fontSize: 16),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => controller.reset(),
             style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            ),
            child: const Text('Edit'),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

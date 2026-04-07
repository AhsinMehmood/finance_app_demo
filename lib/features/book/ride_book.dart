import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'booking_state.dart';
import 'widgets/ride_map.dart';
import 'widgets/booking_bottom_sheet.dart';

class RideBook extends StatefulWidget {
  const RideBook({super.key});

  @override
  State<RideBook> createState() => _RideBookState();
}

class _RideBookState extends State<RideBook> {
  final BookingController _bookingController = BookingController();

  @override
  void initState() {
    super.initState();
    _bookingController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _bookingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
            child: IconButton(
              icon: const Icon(Icons.arrow_back, size: 20),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),
      body: Stack(
        children: [
          // The Map
          Positioned.fill(
            child: RideMap(controller: _bookingController),
          ),
          
          // Floating "Pickup Here" Marker (Screen Center)
          if (_bookingController.currentStep == BookingStep.pickup)
            Align(
              alignment: Alignment.center,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 25.0), // Offset for pin point
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 10)],
                      ),
                      child: const Text(
                        'Pickup Here',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const Icon(Icons.location_on, size: 40, color: Colors.black),
                  ],
                ),
              ),
            ),

          // Bottom Sheet UI
          Align(
            alignment: Alignment.bottomCenter,
            child: BookingBottomSheet(controller: _bookingController),
          ),
        ],
      ),
    );
  }
}

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../booking_state.dart';

class AnimatedRouteMap extends StatefulWidget {
  final BookingController controller;
  const AnimatedRouteMap({super.key, required this.controller});

  @override
  State<AnimatedRouteMap> createState() => _AnimatedRouteMapState();
}

class _AnimatedRouteMapState extends State<AnimatedRouteMap> {
  final Completer<GoogleMapController> _mapController =
      Completer<GoogleMapController>();

  final Set<Polyline> _polylines = {};
  final List<LatLng> _animatedPoints = [];
  Timer? _timer;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _startRouteAnimation();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startRouteAnimation() {
    final fullPoints = widget.controller.routePoints;
    if (fullPoints.isEmpty) return;

    _timer = Timer.periodic(const Duration(milliseconds: 150), (timer) {
      if (_currentIndex < fullPoints.length) {
        setState(() {
          _animatedPoints.add(fullPoints[_currentIndex]);
          _polylines.clear();
          _polylines.add(
            Polyline(
              polylineId: const PolylineId('animated_route'),
              points: List.from(_animatedPoints),
              color: Colors.black,
              width: 5,
              jointType: JointType.round,
              startCap: Cap.roundCap,
              endCap: Cap.roundCap,
            ),
          );
        });
        _currentIndex++;
      } else {
        timer.cancel();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: widget.controller.pickupLocation!,
          zoom: 14.5,
        ),
        onMapCreated: (GoogleMapController controller) {
          _mapController.complete(controller);
          _applyMapStyle(controller);
          
          // Fit bounds after a short delay
          Future.delayed(const Duration(milliseconds: 500), () {
            LatLngBounds bounds = LatLngBounds(
              southwest: const LatLng(37.4279, -122.0883),
              northeast: const LatLng(37.4329, -122.0857),
            );
            controller.animateCamera(CameraUpdate.newLatLngBounds(bounds, 50));
          });
        },
        polylines: _polylines,
        markers: {
          Marker(
            markerId: const MarkerId('start'),
            position: widget.controller.pickupLocation!,
            icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
          ),
          Marker(
            markerId: const MarkerId('end'),
            position: widget.controller.destinationLocation!,
            icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
          ),
        },
        rotateGesturesEnabled: false,
        scrollGesturesEnabled: false,
        tiltGesturesEnabled: false,
        zoomGesturesEnabled: false,
        myLocationButtonEnabled: false,
      ),
    );
  }

  void _applyMapStyle(GoogleMapController controller) {
    String zeovaStyle = '''
      [
        {"elementType": "geometry", "stylers": [{"color": "#f5f5f5"}]},
        {"elementType": "labels.icon", "stylers": [{"visibility": "off"}]},
        {"elementType": "labels.text.fill", "stylers": [{"color": "#333333"}]},
        {"elementType": "labels.text.stroke", "stylers": [{"color": "#f5f5f5"}]},
        {"featureType": "poi", "stylers": [{"visibility": "off"}]},
        {"featureType": "road", "elementType": "geometry", "stylers": [{"color": "#ffffff"}]},
        {"featureType": "road.highway", "elementType": "geometry", "stylers": [{"color": "#dadada"}]},
        {"featureType": "water", "elementType": "geometry", "stylers": [{"color": "#d9d9d9"}]}
      ]
    ''';
    controller.setMapStyle(zeovaStyle);
  }
}

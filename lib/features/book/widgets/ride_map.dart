import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../booking_state.dart';

class RideMap extends StatefulWidget {
  final BookingController controller;
  const RideMap({super.key, required this.controller});

  @override
  State<RideMap> createState() => _RideMapState();
}

class _RideMapState extends State<RideMap> {
  final Completer<GoogleMapController> _mapController =
      Completer<GoogleMapController>();

  static const CameraPosition _initialPosition = CameraPosition(
    target: LatLng(37.42796133580664, -122.085749655962),
    zoom: 15.0,
  );

  final Set<Marker> _markers = {};
  final Set<Polyline> _polylines = {};

  @override
  void initState() {
    super.initState();
    _loadCustomMarkers();
    widget.controller.addListener(_onStepChanged);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onStepChanged);
    super.dispose();
  }

  Future<void> _loadCustomMarkers() async {
    // In a real app, load custom icons here.
    // For now, use default markers, but I'll add logic to position them.
    _updateMarkers();
  }

  void _onStepChanged() {
    _updateMarkers();
    _updateCamera();
  }

  void _updateMarkers() {
    setState(() {
      _markers.clear();
      _polylines.clear();
      
      // Car markers (simulated)
      _markers.add(
        Marker(
          markerId: const MarkerId('car_1'),
          position: const LatLng(37.4285, -122.086),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
          infoWindow: const InfoWindow(title: 'Zeova X'),
        ),
      );

      // Pickup marker
      if (widget.controller.pickupLocation != null) {
        _markers.add(
          Marker(
            markerId: const MarkerId('pickup'),
            position: widget.controller.pickupLocation!,
            icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
            infoWindow: const InfoWindow(title: 'Pickup Here'),
          ),
        );
      }

      // Route Polyline during selection/confirmation
      if (widget.controller.currentStep == BookingStep.chooseRide || 
          widget.controller.currentStep == BookingStep.pickup) {
        _polylines.add(
          Polyline(
            polylineId: const PolylineId('route'),
            points: widget.controller.routePoints,
            color: Colors.black,
            width: 4,
          )
        );

        // Destination Marker
        if (widget.controller.destinationLocation != null) {
          _markers.add(
            Marker(
              markerId: const MarkerId('destination'),
              position: widget.controller.destinationLocation!,
              icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
              infoWindow: const InfoWindow(title: 'Destination'),
            ),
          );
        }
      }
    });
  }

  Future<void> _updateCamera() async {
    final GoogleMapController controller = await _mapController.future;
    
    switch (widget.controller.currentStep) {
      case BookingStep.schedule:
        controller.animateCamera(
          CameraUpdate.newCameraPosition(
            CameraPosition(target: widget.controller.pickupLocation!, zoom: 16.0),
          ),
        );
        break;
      case BookingStep.chooseRide:
      case BookingStep.pickup:
      case BookingStep.confirmed:
        // Show the entire route
        LatLngBounds bounds = LatLngBounds(
          southwest: const LatLng(37.4279, -122.0883),
          northeast: const LatLng(37.4329, -122.0857),
        );
        controller.animateCamera(CameraUpdate.newLatLngBounds(bounds, 100));
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GoogleMap(
      initialCameraPosition: _initialPosition,
      onMapCreated: (GoogleMapController controller) {
        _mapController.complete(controller);
        _applyMapStyle(controller);
      },
      markers: _markers,
      polylines: _polylines,
      myLocationEnabled: false,
      myLocationButtonEnabled: false,
      zoomControlsEnabled: false,
      mapToolbarEnabled: false,
    );
  }

  void _applyMapStyle(GoogleMapController controller) {
    // High-fidelity Silver style matching the screenshots
    String zeovaStyle = '''
      [
        {"elementType": "geometry", "stylers": [{"color": "#f5f5f5"}]},
        {"elementType": "labels.icon", "stylers": [{"visibility": "off"}]},
        {"elementType": "labels.text.fill", "stylers": [{"color": "#333333"}]},
        {"elementType": "labels.text.stroke", "stylers": [{"color": "#f5f5f5"}]},
        {"featureType": "administrative.land_parcel", "elementType": "labels.text.fill", "stylers": [{"color": "#bdbdbd"}]},
        {"featureType": "poi", "elementType": "geometry", "stylers": [{"color": "#eeeeee"}]},
        {"featureType": "poi", "elementType": "labels.text.fill", "stylers": [{"color": "#757575"}]},
        {"featureType": "poi.park", "elementType": "geometry", "stylers": [{"color": "#e5e5e5"}]},
        {"featureType": "road", "elementType": "geometry", "stylers": [{"color": "#ffffff"}]},
        {"featureType": "road.arterial", "elementType": "labels.text.fill", "stylers": [{"color": "#757575"}]},
        {"featureType": "road.highway", "elementType": "geometry", "stylers": [{"color": "#dadada"}]},
        {"featureType": "road.highway", "elementType": "labels.text.fill", "stylers": [{"color": "#616161"}]},
        {"featureType": "road.local", "elementType": "labels.text.fill", "stylers": [{"color": "#9e9e9e"}]},
        {"featureType": "transit.line", "elementType": "geometry", "stylers": [{"color": "#e5e5e5"}]},
        {"featureType": "transit.station", "elementType": "geometry", "stylers": [{"color": "#eeeeee"}]},
        {"featureType": "water", "elementType": "geometry", "stylers": [{"color": "#d9d9d9"}]},
        {"featureType": "water", "elementType": "labels.text.fill", "stylers": [{"color": "#9e9e9e"}]}
      ]
    ''';
    controller.setMapStyle(zeovaStyle);
  }
}

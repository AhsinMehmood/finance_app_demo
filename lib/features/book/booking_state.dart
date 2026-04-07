import 'package:flutter/foundation.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

enum BookingStep {
  pickup,    // Select pickup point
  schedule,  // Schedule your ride (Date/Time picker)
  chooseRide, // Choose a ride (Zeova X, Premier, etc.)
  confirmed  // Reservation confirmed
}

class BookingController extends ChangeNotifier {
  BookingStep _currentStep = BookingStep.schedule;
  BookingStep get currentStep => _currentStep;

  String _pickupAddress = 'Gray St. Utica, Pennsylvania';
  String get pickupAddress => _pickupAddress;

  LatLng? _pickupLocation = const LatLng(37.42796133580664, -122.085749655962);
  LatLng? get pickupLocation => _pickupLocation;

  LatLng? _destinationLocation = const LatLng(37.4329, -122.0883); // Nearby point
  LatLng? get destinationLocation => _destinationLocation;

  List<LatLng> _routePoints = [
    const LatLng(37.4279613, -122.085749),
    const LatLng(37.4290, -122.0860),
    const LatLng(37.4305, -122.0865),
    const LatLng(37.4315, -122.0875),
    const LatLng(37.4329, -122.0883),
  ];
  List<LatLng> get routePoints => _routePoints;

  DateTime? _scheduledTime = DateTime.now();
  DateTime? get scheduledTime => _scheduledTime;

  String? _selectedRide = 'Zeova X';
  String? get selectedRide => _selectedRide;

  void nextStep() {
    switch (_currentStep) {
      case BookingStep.schedule:
        _currentStep = BookingStep.chooseRide;
        break;
      case BookingStep.chooseRide:
        _currentStep = BookingStep.pickup;
        break;
      case BookingStep.pickup:
        _currentStep = BookingStep.confirmed;
        break;
      case BookingStep.confirmed:
        _currentStep = BookingStep.schedule; // Reset to start
        break;
    }
    notifyListeners();
  }

  void goToPickup() {
    _currentStep = BookingStep.pickup;
    notifyListeners();
  }

  void confirmRide(String rideType) {
    _selectedRide = rideType;
    _currentStep = BookingStep.pickup; // Choose Ride now leads to Confirm Pickup
    notifyListeners();
  }

  void reset() {
    _currentStep = BookingStep.schedule;
    _selectedRide = 'Zeova X';
    _scheduledTime = DateTime.now();
    notifyListeners();
  }

  void updatePickup(String address, LatLng location) {
    _pickupAddress = address;
    _pickupLocation = location;
    notifyListeners();
  }

  void updateScheduledTime(DateTime time) {
    _scheduledTime = time;
    notifyListeners();
  }
}

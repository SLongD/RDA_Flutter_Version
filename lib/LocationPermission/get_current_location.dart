

import 'package:geolocator/geolocator.dart';

class GetCurrentUser {
  // Main tracking location (e.g. office) - set via setTrackingLocation
  double _trackingLat = 0.0;
  double _trackingLng = 0.0;
  double _allowedRadiusMeters = 100.0;

  /// Sets the main tracking location and allowed radius for check-in.
  /// [latitude] and [longitude] are the target (e.g. office) coordinates.
  /// [radiusMeters] is how close the user must be to count as checked in (default 100m).
  void setTrackingLocation({
    required double latitude,
    required double longitude,
    double radiusMeters = 100.0,
  }) {
    _trackingLat = latitude;
    _trackingLng = longitude;
    _allowedRadiusMeters = radiusMeters;
  }

  /// Gets the current device location (user position).
  Future<Position> getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception('Location services are disabled.');
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.deniedForever) {
      throw Exception(
        'Location permissions are permanently denied. Please enable in app settings.',
      );
    }
    if (permission == LocationPermission.denied) {
      throw Exception('Location permission denied.');
    }

    return await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
    ),
);

  }

  /// Returns true if the current user is within the allowed radius of the tracking location.
  Future<bool> canCheckIn() async {
    Position userPosition = await getCurrentLocation();
    double distanceInMeters = Geolocator.distanceBetween(
      _trackingLat,
      _trackingLng,
      userPosition.latitude,
      userPosition.longitude,
    );
    return distanceInMeters <= _allowedRadiusMeters;
  }

  /// Optional: get distance in meters from current user to tracking location.
  Future<double> getDistanceToTrackingLocation() async {
    Position userPosition = await getCurrentLocation();
    return Geolocator.distanceBetween(
      _trackingLat,
      _trackingLng,
      userPosition.latitude,
      userPosition.longitude,
    );
  }
}

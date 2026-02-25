import 'package:flutter/material.dart';
import 'package:flutter_start/LocationPermission/get_current_location.dart';
import 'package:flutter_start/ViewModel/location_view_model.dart';
import 'package:flutter_start/Widget/range_slider_widget.dart';
import 'package:geolocator/geolocator.dart';
import 'package:lucide_icons/lucide_icons.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  final GetCurrentUser _locationService = GetCurrentUser();

  final _trackingLatController = TextEditingController();
  final _trackingLngController = TextEditingController();

  double _radiusController = 100;

  Position? _currentPosition;
  String? _errorMessage;
  bool _isLoading = false;
  double? _distanceToTracking;
  bool? _isWithinRadius;
  String? _successMessage;

  final raduisLocation = LocationViewModel();
  @override
  void dispose() {
    _trackingLatController.dispose();
    _trackingLngController.dispose();
    super.dispose();
  }

  Future<void> _refreshCurrentLocation() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _currentPosition = null;
      _distanceToTracking = null;
      _isWithinRadius = null;
    });

    try {
      final position = await _locationService.getCurrentLocation();
      setState(() {
        _currentPosition = position;
        _isLoading = false;
      });
      await _checkDistanceIfTrackingSet();
    } catch (e) {
      setState(() {
        _errorMessage = e.toString().replaceFirst('Exception: ', '');
        _isLoading = false;
      });
    }
  }

  Future<void> _checkDistanceIfTrackingSet() async {
    final lat = double.tryParse(_trackingLatController.text);
    final lng = double.tryParse(_trackingLngController.text);
    // final double? lat = 11.511145;
    // final double? lng = 104.934261;
    final radius = _radiusController;

    if (lat == null || lng == null || radius == 0.0) return;

    _locationService.setTrackingLocation(
      latitude: lat,
      longitude: lng,
      radiusMeters: radius,
    );

    try {
      final canCheckIn = await _locationService.canCheckIn();
      final distance = await _locationService.getDistanceToTrackingLocation();
      setState(() {
        _distanceToTracking = distance;
        _isWithinRadius = canCheckIn;
      });
    } catch (_) {
      setState(() {
        _distanceToTracking = null;
        _isWithinRadius = null;
      });
    }
  }

  Future<void> _setTrackingAndCheck() async {
    final lat = double.tryParse(_trackingLatController.text);
    final lng = double.tryParse(_trackingLngController.text);
    final radius = _radiusController;

    if (lat == null || lng == null) {
      setState(() {
        _errorMessage = 'Enter valid latitude and longitude.';
        _successMessage = null; // clear success
      });
      return;
    }

    if (radius <= 0) {
      setState(() {
        _errorMessage = 'Enter a valid radius (meters) greater than 0.';
        _successMessage = null;
      });
      return;
    }

    setState(() {
      _errorMessage = null;
      _successMessage = null;
      _isLoading = true;
    });

    _locationService.setTrackingLocation(
      latitude: lat,
      longitude: lng,
      radiusMeters: radius,
    );

    try {
      final canCheckIn = await _locationService.canCheckIn();
      final distance = await _locationService.getDistanceToTrackingLocation();

      if (!mounted) return;

      setState(() {
        _distanceToTracking = distance;
        _isWithinRadius = canCheckIn;
        _isLoading = false;

        if (canCheckIn) {
          _successMessage = 'Location set successfully! You are within radius.';
        } else {
          _successMessage =
              'Location set successfully! But you are outside radius.';
        }
        
        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_successMessage!),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 2),
            behavior: SnackBarBehavior.floating,
            margin: const EdgeInsets.all(16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        );

        _successMessage = null;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _errorMessage = e.toString().replaceFirst('Exception: ', '');
        _successMessage = null;
        _isLoading = false;
        _distanceToTracking = null;
        _isWithinRadius = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        backgroundColor: Colors.grey.shade200,
        title: const Text('Set Location'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildTrackingLocationSection(),
            const SizedBox(height: 24),
            _checkInDistance(),
            const SizedBox(height: 24),
            //_buildCurrentLocationSection(),
            const SizedBox(height: 15),
            _buildLocationButton(),
            if (_errorMessage != null) ...[
              const SizedBox(height: 16),
              _buildError(),
            ],
            // if (_successMessage != null) ...[
            //   const SizedBox(height: 16),
            //   Card(
            //     color: Colors.green.shade100,
            //     child: Padding(
            //       padding: const EdgeInsets.all(12),
            //       child: Row(
            //         children: [
            //           const Icon(Icons.check_circle, color: Colors.green),
            //           const SizedBox(width: 12),
            //           Expanded(
            //             child: Text(
            //               _successMessage!,
            //               style: const TextStyle(
            //                   color: Colors.green, fontWeight: FontWeight.w500),
            //             ),
            //           ),
            //         ],
            //       ),
            //     ),
            //   ),
            // ],
          ],
        ),
      ),
    );
  }

  Widget _buildCurrentLocationSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (_currentPosition != null)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _infoRow('Latitude',
                      _currentPosition!.latitude.toStringAsFixed(6)),
                  _infoRow('Longitude',
                      _currentPosition!.longitude.toStringAsFixed(6)),
                  if (_distanceToTracking != null) ...[
                    const Divider(height: 24),
                    _infoRow('Distance to tracking',
                        '${_distanceToTracking!.toStringAsFixed(1)} m'),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          _isWithinRadius == true
                              ? Icons.check_circle
                              : Icons.cancel,
                          color: _isWithinRadius == true
                              ? Colors.green
                              : Colors.red,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          _isWithinRadius == true
                              ? 'Within radius (can check in)'
                              : 'Outside radius',
                          style: TextStyle(
                            color: _isWithinRadius == true
                                ? Colors.green
                                : Colors.red,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              )
            else if (!_isLoading && _errorMessage == null)
              const Text(
                'Tap refresh to get your current location.',
                style: TextStyle(color: Colors.grey),
              ),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: RichText(
        text: TextSpan(
          style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color),
          children: [
            TextSpan(
                text: '$label: ',
                style: const TextStyle(fontWeight: FontWeight.w500)),
            TextSpan(text: value),
          ],
        ),
      ),
    );
  }

  Widget _buildTrackingLocationSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(13)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ElevatedButton.icon(
              onPressed: () async {
                await _refreshCurrentLocation(); // if this is async

                if (_currentPosition != null) {
                  setState(() {
                    _trackingLatController.text =
                        _currentPosition!.latitude.toStringAsFixed(6);
                    _trackingLngController.text =
                        _currentPosition!.longitude.toStringAsFixed(6);
                  });
                } else {
                  // Handle the case when position is still null
                  if (!mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('Unable to get current location')),
                  );
                }
              },
              style: ButtonStyle(
                backgroundColor: const WidgetStatePropertyAll(
                    Color.fromRGBO(40, 84, 231, 1)),
                elevation: const WidgetStatePropertyAll(0),
                overlayColor: const WidgetStatePropertyAll(Colors.transparent),
                padding: const WidgetStatePropertyAll(
                    EdgeInsets.symmetric(vertical: 5)),
                shape: const WidgetStatePropertyAll(RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                )),
                foregroundColor: const WidgetStatePropertyAll(Colors.blue),
                minimumSize:
                    const WidgetStatePropertyAll(Size(double.infinity, 48)),
                alignment: Alignment.center,
              ),
              icon:
                  Icon(LucideIcons.locateFixed, color: Colors.white, size: 25),
              label: Text(
                "Get Current Location",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
              )),
          const SizedBox(height: 25),
          Text(
            "Latitude",
            style: TextStyle(color: Colors.black),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _trackingLatController,
            decoration: InputDecoration(
              hintText: 'e.g. 11.5564',
              hintStyle: TextStyle(color: Colors.grey),
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
                  color: Colors.grey.shade200,
                  width: 1.0,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: Colors.blue,
                  width: 2.0,
                ),
              ),
            ),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
          ),
          const SizedBox(height: 20),
          Text(
            "Longitude",
            style: TextStyle(color: Colors.black),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _trackingLngController,
            decoration: InputDecoration(
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              hintText: 'e.g. 104.9282',
              hintStyle: TextStyle(color: Colors.grey),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
                  color: Colors.grey.shade200,
                  width: 1.0,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: Colors.blue,
                  width: 2.0,
                ),
              ),
            ),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
          ),
        ],
      ),
    );
  }

  Widget _checkInDistance() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(13), color: Colors.white),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            "Check-In Distance",
            style: TextStyle(
                color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 15),
          Text(
            "Set the maximum distance from center location to allow check-in",
            style: TextStyle(color: Colors.grey, fontSize: 14),
            softWrap: true,
            overflow: TextOverflow.visible,
          ),
          const SizedBox(height: 15),
          RangeSliderWidget(onValueChange: (value) {
            setState(() {
              _radiusController = value ?? 10.0;
            });
          }),
        ],
      ),
    );
  }

  Widget _buildLocationButton() {
    return ElevatedButton(
        onPressed: () async {
          await _setTrackingAndCheck();
        },
        style: ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(
              (_trackingLngController.text.isEmpty &&
                      _trackingLngController.text.isEmpty)
                  ? Colors.grey.shade300
                  : Color.fromRGBO(40, 84, 231, 1)),
          elevation: const WidgetStatePropertyAll(0),
          overlayColor: const WidgetStatePropertyAll(Colors.transparent),
          padding:
              const WidgetStatePropertyAll(EdgeInsets.symmetric(vertical: 5)),
          shape: const WidgetStatePropertyAll(RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
          )),
          foregroundColor: const WidgetStatePropertyAll(Colors.blue),
          minimumSize: const WidgetStatePropertyAll(Size(double.infinity, 48)),
          alignment: Alignment.center,
        ),
        child: Text(
          "Set Location",
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
          ),
        ));
  }

  Widget _buildError() {
    return Card(
      color: Theme.of(context).colorScheme.errorContainer,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Icon(Icons.error_outline,
                color: Theme.of(context).colorScheme.onErrorContainer),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                _errorMessage!,
                style: TextStyle(
                    color: Theme.of(context).colorScheme.onErrorContainer),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

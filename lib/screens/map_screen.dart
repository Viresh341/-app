import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../services/location_service.dart';
import '../services/fare_service.dart';
import 'ride_summary_screen.dart';

class MapScreen extends StatefulWidget {
  final String userName;
  final VoidCallback? onBack;

  const MapScreen({super.key, required this.userName, this.onBack});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final LocationService _locationService = LocationService();
  GoogleMapController? mapController;
  LatLng? currentPosition;
  LatLng? destination;
  double distanceKm = 0;
  double fare = 0;
  String selectedVehicle = 'Auto';

  @override
  void initState() {
    super.initState();
    loadLocation();
  }

  Future<void> loadLocation() async {
    try {
      final position = await _locationService.getCurrentLocation();
      setState(() {
        currentPosition = LatLng(position.latitude, position.longitude);
      });
      // Automatically move camera to current location
      mapController?.animateCamera(
        CameraUpdate.newLatLngZoom(currentPosition!, 15),
      );
    } catch (e) {
      // Handle error
    }
  }

  void selectDestination(LatLng latLng) {
    if (currentPosition == null) return;
    setState(() {
      destination = latLng;
      double distanceMeters = _locationService.calculateDistance(
        currentPosition!.latitude,
        currentPosition!.longitude,
        destination!.latitude,
        destination!.longitude,
      );
      distanceKm = distanceMeters / 1000;
      _calculateFare();
    });
  }

  void _calculateFare() {
    double baseFare = FareService.calculateFare(distanceKm);
    setState(() {
      if (selectedVehicle == 'Mini') fare = baseFare * 1.2;
      else if (selectedVehicle == 'Prime') fare = baseFare * 1.5;
      else fare = baseFare; // Auto
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          currentPosition == null
              ? const Center(child: CircularProgressIndicator())
              : GoogleMap(
                  initialCameraPosition: CameraPosition(target: currentPosition!, zoom: 15),
                  onMapCreated: (controller) {
                    mapController = controller;
                  },
                  myLocationEnabled: true,
                  myLocationButtonEnabled: true,
                  onTap: selectDestination,
                  markers: {
                    Marker(
                      markerId: const MarkerId("curr"), 
                      position: currentPosition!,
                      infoWindow: const InfoWindow(title: "My Location"),
                    ),
                    if (destination != null) 
                      Marker(
                        markerId: const MarkerId("dest"), 
                        position: destination!,
                        infoWindow: const InfoWindow(title: "Destination"),
                        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
                      ),
                  },
                ),
          
          Positioned(
            top: 40,
            left: 20,
            child: CircleAvatar(
              backgroundColor: Colors.white,
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.black), 
                onPressed: () {
                  if (widget.onBack != null) {
                    widget.onBack!();
                  } else {
                    Navigator.pop(context);
                  }
                }
              ),
            ),
          ),

          if (destination != null)
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                  boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10)],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(width: 40, height: 5, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10))),
                    const SizedBox(height: 20),
                    const Text("Select your Ride", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 20),
                    
                    _vehicleOption("Auto", Icons.electric_rickshaw, "₹${fare.toStringAsFixed(0)}", "3 min away"),
                    _vehicleOption("Mini", Icons.directions_car, "₹${(fare * 1.2).toStringAsFixed(0)}", "5 min away"),
                    _vehicleOption("Prime", Icons.directions_car_filled, "₹${(fare * 1.5).toStringAsFixed(0)}", "2 min away"),
                    
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        const Icon(Icons.payment, size: 20),
                        const SizedBox(width: 10),
                        const Text("Cash", style: TextStyle(fontWeight: FontWeight.bold)),
                        const Icon(Icons.keyboard_arrow_right, size: 16),
                        const Spacer(),
                        const Text("Apply Promo", style: TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RideSummaryScreen(distance: distanceKm, fare: fare))),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        ),
                        child: Text("Book $selectedVehicle", style: const TextStyle(color: Colors.white, fontSize: 18)),
                      ),
                    )
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _vehicleOption(String type, IconData icon, String price, String time) {
    bool isSelected = selectedVehicle == type;
    return InkWell(
      onTap: () {
        setState(() { 
          selectedVehicle = type; 
          _calculateFare(); 
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: isSelected ? Colors.deepPurple.withOpacity(0.05) : Colors.transparent,
          border: Border.all(color: isSelected ? Colors.deepPurple : Colors.grey.shade200, width: 2),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          children: [
            Icon(icon, size: 30, color: isSelected ? Colors.deepPurple : Colors.black87),
            const SizedBox(width: 15),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(type, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Text(time, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
            const Spacer(),
            Text(price, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ),
      ),
    );
  }
}

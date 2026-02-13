import 'package:flutter/material.dart';

class RideSummaryScreen extends StatelessWidget {

  final double distance;
  final double fare;

  const RideSummaryScreen({
    super.key,
    required this.distance,
    required this.fare,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ride Summary")),
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(20),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Distance: ${distance.toStringAsFixed(2)} km"),
                const SizedBox(height: 10),
                Text("Total Fare: ₹${fare.toStringAsFixed(2)}"),
                const SizedBox(height: 20),
                const Text("Thank you for choosing ಪ್ರಯಾಣ ❤️"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

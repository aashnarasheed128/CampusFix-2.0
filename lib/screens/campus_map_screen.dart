import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class CampusMapScreen extends StatelessWidget {
  const CampusMapScreen({super.key});

  // Full Google Maps URL for the campus
  final String _collegeMapUrl =
      "https://www.google.com/maps/place/Mar+Athanasius+College+of+Engineering+Kothamangalam/@10.053937,76.616756,17z/data=!3m1!4b1!4m6!3m5!1s0x3b07e6154a2133e5:0x2c26b2d532bb30ea!8m2!3d10.053937!4d76.6193309!16zL20vMDR0ejJ6?entry=ttu&g_ep=EgoyMDI1MTIwOS4wIKXMDSoKLDEwMDc5MjA2OUgBUAM%3D";

  // Google Maps directions URL
  final String _directionsUrl =
      "https://www.google.com/maps/dir/?api=1&destination=Mar+Athanasius+College+of+Engineering+Kothamangalam";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Campus Map"),
        backgroundColor: Colors.blue.shade700,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Campus Image
              SizedBox(
                height: 150,
                child: Image.network(
                  "assets/images/campus.png",
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 20),
              
              // Location Icon
              const Icon(
                Icons.location_on,
                size: 90,
                color: Colors.blue,
              ),
              const SizedBox(height: 20),

              // Campus Name
              const Text(
                "Mar Athanasius College of Engineering\nKothamangalam",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 30),

              // Open Map Button
              ElevatedButton.icon(
                icon: const Icon(Icons.map),
                label: const Text("Open in Google Maps"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade700,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                ),
                onPressed: () async {
                  final uri = Uri.parse(_collegeMapUrl);
                  if (await canLaunchUrl(uri)) {
                    await launchUrl(uri,
                        mode: LaunchMode.externalApplication);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text("Could not open Google Maps.")),
                    );
                  }
                },
              ),
              const SizedBox(height: 15),

              // Get Directions Button
              ElevatedButton.icon(
                icon: const Icon(Icons.directions),
                label: const Text("Get Directions"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade700,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                ),
                onPressed: () async {
                  final uri = Uri.parse(_directionsUrl);
                  if (await canLaunchUrl(uri)) {
                    await launchUrl(uri,
                        mode: LaunchMode.externalApplication);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text("Could not open Google Maps.")),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

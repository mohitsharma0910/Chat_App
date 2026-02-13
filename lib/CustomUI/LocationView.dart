// import 'package:flutter/material.dart';
// import 'package:geocoding/geocoding.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:url_launcher/url_launcher.dart';
//
// class LocationView extends StatelessWidget {
//   const LocationView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Open Google Maps Example")),
//       body: Center(
//         child: IconCreation(Icons.location_pin, Colors.teal, "Location"),
//       ),
//     );
//   }
//
//   Widget IconCreation(IconData icon, Color color, String label) {
//     return InkWell(
//       onTap: OpenGoogleMap,
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(icon, color: color, size: 30),
//           const SizedBox(height: 5),
//           Text(label, style: const TextStyle(fontSize: 14)),
//         ],
//       ),
//     );
//   }
//
//   //check permission
//   Future<void> OpenGoogleMap() async {
//     LocationPermission permission;
//     bool serviceEnabled;
//
//     // Check location service
//     serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) {
//       return Future.error('Location services are disabled.');
//     }
//
//     permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) {
//         return Future.error('Location permissions are denied');
//       }
//     }
//
//     if (permission == LocationPermission.denied) {
//       return Future.error('Location Permission are permanently denied...');
//     }
//
//     //get current position
//     Position position = await Geolocator.getCurrentPosition(
//       desiredAccuracy: LocationAccuracy.high,
//     );
//
//     //Reverse geocode
//     List<Placemark> placemarks = await placemarkFromCoordinates(
//       position.latitude,
//       position.longitude,
//     );
//     Placemark place = placemarks[0];
//     print(
//       'Current Location: ${place.street}, ${place.locality}, ${place.country}',
//     );
//
//     final String googleMapurl =
//         "https://www.google.com/maps/search/?api=1&query=${position.latitude},${position.longitude}";
//     if (await canLaunchUrl(Uri.parse(googleMapurl))) {
//       await launchUrl(
//         Uri.parse(googleMapurl),
//         mode: LaunchMode.externalApplication,
//       );
//     } else {
//       throw 'Could not open Google Maps.';
//     }
//   }
// }

import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:url_launcher/url_launcher.dart';

class LocationHelper {
  //Reusable widget for location icon
  static Widget iconCreation(IconData icon, Color color, String label) {
    return InkWell(
      onTap: openGoogleMap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 30),
          const SizedBox(height: 5),
          Text(label, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }

  // Function to open Google Maps with current location
  static Future<void> openGoogleMap() async {
    LocationPermission permission;
    bool serviceEnabled;

    // Check if location services are enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    // Check permissions
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error('Location permissions are permanently denied.');
    }

    // Get current position
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    // Reverse geocoding
    List<Placemark> placemarks = await placemarkFromCoordinates(
      position.latitude,
      position.longitude,
    );
    Placemark place = placemarks[0];
    print(
      'Current Location: ${place.street}, ${place.locality}, ${place.country}',
    );

    // Open Google Maps
    final String googleMapurl =
        "https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent("${position.latitude},${position.longitude}")}";

    if (await canLaunchUrl(Uri.parse(googleMapurl))) {
      await launchUrl(
        Uri.parse(googleMapurl),
        mode: LaunchMode.externalApplication,
      );
    } else {
      debugPrint('Could not open Google Maps.');
    }
  }
}

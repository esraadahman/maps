// import 'package:flutter/material.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';

// class GoogleMapExample extends StatefulWidget {
//   const GoogleMapExample({super.key});

//   @override
//   State<GoogleMapExample> createState() => _GoogleMapExampleState();
// }

// class _GoogleMapExampleState extends State<GoogleMapExample> {
//   // Controller for the Google Map
//   GoogleMapController? mapController;

//   // Set of markers to show on the map
//   final Set<Marker> _markers = {};

//   @override
//   void initState() {
//     super.initState();

//     // ✅ Create a marker when the screen initializes
//     _markers.add(
//       Marker(
//         // 🔹 A unique ID for this marker (required)
//         markerId: const MarkerId("cairo_marker"),

//         // 📍 Marker position (latitude, longitude)
//         position: const LatLng(30.0444, 31.2357),

//         // 🏷️ Information window (shown when user taps the marker)
//         infoWindow: const InfoWindow(
//           title: "Cairo", // Main title (bold text)
//           snippet: "Capital of Egypt", // Small subtitle
//         ),

//         // 👆 Action when user taps the marker itself
//         onTap: () {
//           debugPrint("Marker 'Cairo' tapped!");
//         },

//         // 🖼️ Custom marker icon
//         // Default icon is a red pin, but you can replace it with a custom BitmapDescriptor
//         icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
//         // Example of using custom image (uncomment after you add your asset):
//         // icon: BitmapDescriptor.fromAssetImage(
//         //   const ImageConfiguration(),
//         //   'assets/images/custom_marker.png',
//         // ),
//       ),
//     );
//   }

//    // 🟣 Polygon (same idea as PolygonLayer in flutter_map)
//   final Set<Polygon> _polygons = {
//     Polygon(
//       polygonId: const PolygonId('cairo_area'),
//       points: const [
//         LatLng(30.0500, 31.2300),
//         LatLng(30.0450, 31.2400),
//         LatLng(30.0400, 31.2350),
//         LatLng(30.0425, 31.2250),
//       ],
//       strokeColor: Colors.purple, // 🔹 Border color
//       strokeWidth: 3, // 🔹 Border width
//       fillColor: Colors.purpleAccent.withOpacity(0.3), // 🔹 Fill color
//       consumeTapEvents: true, // allows polygon to respond to taps
//       onTap: () {
//         debugPrint("Polygon tapped — Cairo Area");
//       },
//     ),
//   };

//  // 🔵 Circle set (like flutter_map’s CircleLayer)
//   final Set<Circle> _circles = {
//     Circle(
//       circleId: CircleId('tahrir_circle'),
//       center: LatLng(30.0444, 31.2357), // Center same as marker
//       radius: 200, // Radius in meters
//       fillColor: Colors.redAccent.withOpacity(0.3), // Fill color with opacity
//       strokeColor: Colors.red, // Circle border color
//       strokeWidth: 2, // Border width
//     ),
//   };

//  // 🔴 Polyline (connects multiple points like a route)
//   final Set<Polyline> _polylines = {
//     Polyline(
//       polylineId: PolylineId('route1'),
//       points: [
//         LatLng(30.0459, 31.2243), // Cairo Tower
//         LatLng(30.0444, 31.2357), // Tahrir Square
//         LatLng(30.0561, 31.2394), // Egyptian Museum
//       ],
//       color: Colors.purple, // Line color
//       width: 4, // Line thickness
//       startCap: Cap.roundCap, // Rounded start
//       endCap: Cap.roundCap, // Rounded end
//       jointType: JointType.round, // Smooth corner joints
//     ),
//   };

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Google Map Marker Example")),
//       body: GoogleMap(
//         mapType: MapType.normal, // normal, satellite, terrain, hybrid
//         initialCameraPosition: const CameraPosition(
//           target: LatLng(30.0444, 31.2357), // Starting point (Cairo)
//           zoom: 12,
//         ),

//         // 👇 Add markers to map
//         markers: _markers,

//         // 🔹 Add polygon(s)
//         polygons: _polygons,

//         // 🔹 Add circle(s)
//         circles: _circles,

//         // 🔹 Add polyline(s)
//         polylines: _polylines,


//         // 🔄 When the map is created, keep the controller
//         onMapCreated: (GoogleMapController controller) {
//           mapController = controller;
//         },
//       ),
//     );
//   }
// }

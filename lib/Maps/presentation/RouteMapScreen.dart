// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';
// import 'package:http/http.dart' as http;
// import 'package:geolocator/geolocator.dart';

// class RouteMapScreen extends StatefulWidget {
//   const RouteMapScreen({super.key});

//   @override
//   State<RouteMapScreen> createState() => _RouteMapScreenState();
// }

// class _RouteMapScreenState extends State<RouteMapScreen> {
//   final MapController _mapController = MapController();

//   final TextEditingController _currentController = TextEditingController();
//   final TextEditingController _destinationController = TextEditingController();

//   LatLng? _currentLatLng;
//   LatLng? _destinationLatLng;
//   List<LatLng> _routePoints = [];

//   bool _isLoading = false;

//   /// Get current user location using Geolocator
//   Future<void> _getCurrentLocation() async {
//     bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Please enable location services')),
//       );
//       return;
//     }

//     LocationPermission permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Location permission denied')),
//         );
//         return;
//       }
//     }

//     final pos = await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.high);

//     setState(() {
//       _currentLatLng = LatLng(pos.latitude, pos.longitude);
//       _currentController.text =
//           "${pos.latitude.toStringAsFixed(4)}, ${pos.longitude.toStringAsFixed(4)}";
//     });

//     _mapController.move(_currentLatLng!, 13);
//   }

//   /// Convert text (place name) to LatLng using Nominatim
//   Future<LatLng?> _getCoordinatesFromPlace(String place) async {
//     if (place.trim().isEmpty) return null;
//     final url = Uri.parse(
//         'https://nominatim.openstreetmap.org/search?q=$place&format=json&addressdetails=1');
//     final response =
//         await http.get(url, headers: {'User-Agent': 'FlutterApp'});

//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       if (data.isNotEmpty) {
//         final lat = double.parse(data[0]['lat']);
//         final lon = double.parse(data[0]['lon']);
//         return LatLng(lat, lon);
//       }
//     }
//     return null;
//   }

//   /// Fetch route between two points using OpenRouteService (no key version)
//   Future<void> _drawRoute() async {
//     final fromText = _currentController.text.trim();
//     final toText = _destinationController.text.trim();

//     if (fromText.isEmpty || toText.isEmpty) return;

//     setState(() => _isLoading = true);

//     // Get coordinates
//     final start = _currentLatLng ?? await _getCoordinatesFromPlace(fromText);
//     final end = await _getCoordinatesFromPlace(toText);

//     if (start == null || end == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Could not find one or both locations')),
//       );
//       setState(() => _isLoading = false);
//       return;
//     }

//     // Fetch simple route from openrouteservice (demo)
//     final url = Uri.parse(
//         'https://router.project-osrm.org/route/v1/driving/${start.longitude},${start.latitude};${end.longitude},${end.latitude}?overview=full&geometries=geojson');
//     final response = await http.get(url);

//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       final coords =
//           data['routes'][0]['geometry']['coordinates'] as List<dynamic>;

//       setState(() {
//         _destinationLatLng = end;
//         _routePoints = coords
//             .map((c) => LatLng(c[1].toDouble(), c[0].toDouble()))
//             .toList();
//       });

//       // Move camera to show route center
//       _mapController.move(
//           LatLng((start.latitude + end.latitude) / 2,
//               (start.longitude + end.longitude) / 2),
//           10);
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Failed to fetch route')),
//       );
//     }

//     setState(() => _isLoading = false);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Route Finder")),
//       body: Column(
//         children: [
//           // --- Text fields and buttons ---
//           Padding(
//             padding: const EdgeInsets.all(10.0),
//             child: Column(
//               children: [
//                 Row(
//                   children: [
//                     Expanded(
//                       child: TextField(
//                         controller: _currentController,
//                         decoration: const InputDecoration(
//                           labelText: 'Your location',
//                           border: OutlineInputBorder(),
//                         ),
//                       ),
//                     ),
//                     IconButton(
//                       onPressed: _getCurrentLocation,
//                       icon: const Icon(Icons.my_location),
//                       tooltip: "Use current location",
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 10),
//                 TextField(
//                   controller: _destinationController,
//                   decoration: const InputDecoration(
//                     labelText: 'Destination',
//                     border: OutlineInputBorder(),
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 ElevatedButton.icon(
//                   onPressed: _isLoading ? null : _drawRoute,
//                   icon: const Icon(Icons.route),
//                   label: _isLoading
//                       ? const SizedBox(
//                           height: 16,
//                           width: 16,
//                           child: CircularProgressIndicator(strokeWidth: 2),
//                         )
//                       : const Text("Draw Route"),
//                 ),
//               ],
//             ),
//           ),

//           // --- Map ---
//           Expanded(
//             child: FlutterMap(
//               mapController: _mapController,
//               options: MapOptions(
//                 initialCenter: LatLng(30.0444, 31.2357), // Cairo
//                 initialZoom: 11,
//               ),
//               children: [
//                 TileLayer(
//                   urlTemplate:
//                       "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
//                   subdomains: const ['a', 'b', 'c'],
//                 ),
//                 if (_currentLatLng != null)
//                   MarkerLayer(
//                     markers: [
//                       Marker(
//                         point: _currentLatLng!,
//                         width: 50,
//                         height: 50,
//                         child: const Icon(Icons.person_pin_circle,
//                             color: Colors.blue, size: 40),
//                       ),
//                     ],
//                   ),
//                 if (_destinationLatLng != null)
//                   MarkerLayer(
//                     markers: [
//                       Marker(
//                         point: _destinationLatLng!,
//                         width: 50,
//                         height: 50,
//                         child: const Icon(Icons.location_pin,
//                             color: Colors.red, size: 40),
//                       ),
//                     ],
//                   ),
//                 if (_routePoints.isNotEmpty)
//                   PolylineLayer(
//                     polylines: [
//                       Polyline(
//                         points: _routePoints,
//                         strokeWidth: 5,
//                         color: Colors.purple,
//                       ),
//                     ],
//                   ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

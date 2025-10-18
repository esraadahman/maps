import 'dart:convert';
import 'package:latlong2/latlong.dart';
import 'package:http/http.dart' as http;
import 'package:geolocator/geolocator.dart';
import 'package:flutter/material.dart';

class RouteService {
  /// Get current device location
  static Future<LatLng?> getCurrentLocation(BuildContext context) async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      _showMsg(context, 'Please enable location services');
      return null;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        _showMsg(context, 'Location permission denied');
        return null;
      }
    }

    final pos = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);

    return LatLng(pos.latitude, pos.longitude);
  }

  /// Convert place name to LatLng using Nominatim
  static Future<LatLng?> getCoordinatesFromPlace(String place) async {
    if (place.trim().isEmpty) return null;
    final url = Uri.parse(
        'https://nominatim.openstreetmap.org/search?q=$place&format=json&addressdetails=1');

    final response = await http.get(url, headers: {'User-Agent': 'FlutterApp'});
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data.isNotEmpty) {
        final lat = double.parse(data[0]['lat']);
        final lon = double.parse(data[0]['lon']);
        return LatLng(lat, lon);
      }
    }
    return null;
  }

  /// Get polyline route points between two coordinates
  static Future<List<LatLng>> fetchRoute(LatLng start, LatLng end) async {
    final url = Uri.parse(
        'https://router.project-osrm.org/route/v1/driving/${start.longitude},${start.latitude};${end.longitude},${end.latitude}?overview=full&geometries=geojson');

    final response = await http.get(url);
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final coords =
          data['routes'][0]['geometry']['coordinates'] as List<dynamic>;
      return coords.map((c) => LatLng(c[1], c[0])).toList();
    }
    return [];
  }

  static void _showMsg(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

//  static Future<String> getPlaceName(double lat, double lon) async {
//   final url = Uri.parse(
//       "https://nominatim.openstreetmap.org/reverse?format=json&lat=$lat&lon=$lon");
//   final response = await http.get(url, headers: {"User-Agent": "FlutterApp"});

//   if (response.statusCode == 200) {
//     final data = json.decode(response.body);
//     return data["display_name"] ?? "Unknown location";
//   } else {
//     return "Unknown location";
//   }
// }

  static Future<String> getPlaceName(double lat, double lon) async {
    try {
      final url = Uri.parse(
        "https://nominatim.openstreetmap.org/reverse?format=jsonv2&lat=$lat&lon=$lon&addressdetails=1",
      );

      final response = await http.get(
        url,
        headers: {"User-Agent": "FlutterApp (example@app.com)"},
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final address = data["address"] ?? {};

        // Extract place name and city
        final place = address["road"] ??
            address["suburb"] ??
            address["neighbourhood"] ??
            address["village"] ??
            "Unknown place";
        final city = address["city"] ??
            address["town"] ??
            address["county"] ??
            address["state"] ??
            "Unknown city";

        return "$place, $city";
      } else {
        return "Unknown location";
      }
    } catch (e) {
      return "Unknown location";
    }
  }
}

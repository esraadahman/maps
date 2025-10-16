import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class Maps2Screen extends StatefulWidget {
  const Maps2Screen({super.key});

  @override
  State<Maps2Screen> createState() => _Maps2ScreenState();
}

class _Maps2ScreenState extends State<Maps2Screen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Maps 2 Screen'),
        ),
        body: FlutterMap(
            options: MapOptions(
              initialCenter: const LatLng(30.0459, 31.2243),
              initialZoom: 14,
              onTap: (_, __) {},
            ),
            children: [
              TileLayer(
                urlTemplate:
                    "https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}",
                subdomains: const ['a', 'b', 'c'],
              ),

              // make circle around the marker
              // 🟢 Circle around the marker (like Google Maps Circle)
              CircleLayer(
                circles: [
                  CircleMarker(
                    point:
                        const LatLng(30.0444, 31.2357), // Center of the circle
                    radius: 100, // Radius in meters
                    color: Colors.purple.shade200
                        .withOpacity(.3), // Fill color with opacity
                    borderColor: Colors.purple.shade200, // Border color
                    borderStrokeWidth: 2, // Border thickness
                  ),
                ],
              ),

              // 🟣 Polyline (connects multiple points)
              PolylineLayer(
                polylines: [
                  Polyline(
                      points: [
                        const LatLng(30.0559, 31.2153),
                        const LatLng(30.0459, 31.2153), // Tahrir Square
                      ],
                      color: Colors.white, // Line color
                      strokeWidth: 4, // Line thickness
                      pattern:
                          StrokePattern.dashed(segments: [5, 10]) // Dashed line
                      ),
                ],
              ),

              const MarkerLayer(markers: [
                Marker(
                  point: LatLng(30.0444, 31.2357),
                  width: 60,
                  height: 60,
                  child: Icon(
                    Icons.location_pin,
                    color: Colors.red,
                    size: 40,
                  ),
                ),
                Marker(
                  point: LatLng(30.0459, 31.2153),
                  width: 60,
                  height: 60,
                  child: Icon(
                    Icons.location_pin,
                    color: Colors.red,
                    size: 40,
                  ),
                ),
                Marker(
                  point: LatLng(30.0559, 31.2153),
                  width: 60,
                  height: 60,
                  child: Icon(
                    Icons.location_pin,
                    color: Colors.red,
                    size: 40,
                  ),
                )
              ]),
            ]));
  }
}

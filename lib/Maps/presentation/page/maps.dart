import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';


class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  // google map
  // array(collection) of markers types
  final List<Marker> _markers = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    // add initial marker
    _markers.add(
      const Marker(
        point: LatLng(30.0444, 31.2357),
        width: 60,
        height: 60,
        child: Icon(
          Icons.location_pin,
          color: Colors.red,
          size: 40,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Map Screen'),
        ),
        body: Stack(
          children: [
            // GoogleMap(initialCameraPosition: CameraPosition(
            //   target: LatLng(37.43296265331129, -122.08832357078792),
            //   zoom: 10,
            // ),
            // ),
            FlutterMap(
              options: MapOptions(
                initialCenter: const LatLng(30.0444, 31.2357),
                initialZoom: 10,
                onTap: (tapPosition, point) {
                  setState(() {
                    _markers.add(
                      Marker(
                        point: point,
                        width: 60,
                        height: 60,
                        child: const Icon(
                          Icons.location_pin,
                          color: Colors.blue,
                          size: 40,
                        ),
                      ),
                    );
                  });
                },
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
                  subdomains: ['a', 'b', 'c'],
                ),
                MarkerLayer(markers: _markers),
              ],
            ),
            Container(
              alignment: Alignment.topLeft,
              padding: const EdgeInsets.all(20),
              child:
                  // Image.asset(
                  //   'assets/images/logo_dark.png',
                  //   height: 100,
                  // ),
                  const Text(
                'Map Screen',
                style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black54),
              ),
            ),
          ],
        ));
  }
}

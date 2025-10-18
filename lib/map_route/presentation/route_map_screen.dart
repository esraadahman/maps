import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../../map_route/logic/route_service.dart';

class RouteMapScreen extends StatefulWidget {
  const RouteMapScreen({super.key});

  @override
  State<RouteMapScreen> createState() => _RouteMapScreenState();
}

class _RouteMapScreenState extends State<RouteMapScreen> {
  final MapController _mapController = MapController();
  final TextEditingController _currentController = TextEditingController();
  final TextEditingController _destinationController = TextEditingController();

  LatLng? _currentLatLng;
  LatLng? _destinationLatLng;
  List<LatLng> _routePoints = [];

  bool _isLoading = false;

  Future<void> _useCurrentLocation() async {
    final pos = await RouteService.getCurrentLocation(context);
    if (pos != null) {
      String placeName =
          await RouteService.getPlaceName(pos.latitude, pos.longitude);
      setState(() {
        _currentLatLng = pos;
        _currentController.text = placeName;
        //   "${pos.latitude..toStringAsFixed(4)}, ${pos.longitude.toStringAsFixed(4)}";
      });
      _mapController.move(pos, 13);
    }
  }

  Future<void> _drawRoute() async {
    final fromText = _currentController.text.trim();
    final toText = _destinationController.text.trim();

    if (fromText.isEmpty || toText.isEmpty) return;

    setState(() => _isLoading = true);

    final start =
        _currentLatLng ?? await RouteService.getCoordinatesFromPlace(fromText);
    final end = await RouteService.getCoordinatesFromPlace(toText);

    if (start == null || end == null) {
      // RouteService._showMsg(context, 'Could not find one or both locations');
      setState(() => _isLoading = false);
      return;
    }

    final route = await RouteService.fetchRoute(start, end);

    setState(() {
      _destinationLatLng = end;
      _routePoints = route;
      _isLoading = false;
    });

    _mapController.move(
        LatLng((start.latitude + end.latitude) / 2,
            (start.longitude + end.longitude) / 2),
        10);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Route Finder")),
      body: Column(
        children: [
          _buildSearchSection(),
          Expanded(child: _buildMap()),
        ],
      ),
    );
  }

  Widget _buildSearchSection() {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _currentController,
                  decoration: const InputDecoration(
                    labelText: 'Your location',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              IconButton(
                onPressed: _useCurrentLocation,
                icon: const Icon(Icons.my_location),
                tooltip: "Use current location",
              ),
            ],
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _destinationController,
            decoration: const InputDecoration(
              labelText: 'Destination',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          ElevatedButton.icon(
            onPressed: _isLoading ? null : _drawRoute,
            icon: const Icon(Icons.route),
            label: _isLoading
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text("Draw Route"),
          ),
        ],
      ),
    );
  }

  Widget _buildMap() {
    return FlutterMap(
      mapController: _mapController,
      options: MapOptions(
        initialCenter: LatLng(30.0444, 31.2357),
        initialZoom: 11,
      ),
      children: [
        TileLayer(
          urlTemplate: "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
          subdomains: const ['a', 'b', 'c'],
        ),
        if (_currentLatLng != null)
          MarkerLayer(markers: [
            Marker(
              point: _currentLatLng!,
              width: 50,
              height: 50,
              child: const Icon(Icons.person_pin_circle,
                  color: Colors.blue, size: 40),
            ),
          ]),
        if (_destinationLatLng != null)
          MarkerLayer(markers: [
            Marker(
              point: _destinationLatLng!,
              width: 50,
              height: 50,
              child:
                  const Icon(Icons.location_pin, color: Colors.red, size: 40),
            ),
          ]),
        if (_routePoints.isNotEmpty)
          PolylineLayer(polylines: [
            Polyline(
              points: _routePoints,
              strokeWidth: 5,
              color: Colors.purple,
            ),
          ]),
      ],
    );
  }
}

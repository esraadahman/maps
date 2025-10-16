import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MarkerinfoScreen extends StatefulWidget {
  const MarkerinfoScreen({super.key});

  @override
  State<MarkerinfoScreen> createState() => _MarkerinfoScreenState();
}

class _MarkerinfoScreenState extends State<MarkerinfoScreen> {
  final List<Map<String, dynamic>> places = [
    {
      "point": const LatLng(30.0459, 31.2243),
      "title": "Cairo Tower",
      "desc":
          "The Cairo Tower is a free-standing concrete tower located in the Zamalek district on Gezira Island in the River Nile, Cairo, Egypt. It is the tallest structure in Egypt and North Africa, standing at 187 meters (614 feet) tall."
    },
    {
      "point": const LatLng(30.0444, 31.2357),
      "title": "Tahrir Square",
      "desc":
          " Tahrir Square, also known as Martyr's Square, is a major public town square in downtown Cairo, Egypt. It has been the location and focus for political demonstrations and protests in recent Egyptian history."
    },
    {
      "point": const LatLng(30.0131, 31.2089),
      "title": "Pyramids of Giza",
      "desc":
          "The Pyramids of Giza, located on the Giza Plateau near Cairo, Egypt, are one of the most iconic and enduring symbols of ancient Egyptian civilization. They were built as monumental tombs for pharaohs and are considered one of the Seven Wonders of the Ancient World."
    },
    {
      "point": const LatLng(30.0561, 31.2394),
      "title": "Egyptian Museum",
      "desc":
          "The Egyptian Museum, also known as the Museum of Egyptian Antiquities, is located in Cairo, Egypt. It is one of the most important museums in the world dedicated to ancient Egyptian artifacts and history."
    },
  ];

  LatLng? selectedPoint;
  String? selectedTitle;

  /// Get place name by matching in list
  String? getPlaceName(LatLng point) {
    for (var place in places) {
      LatLng p = place["point"];
      if (p.latitude == point.latitude && p.longitude == point.longitude) {
        return place["title"];
      }
    }
    return null;
  }

// in google map we can use => infoWindow: InfoWindow(title: "place name" , snippet: "description")
// but in flutter_map, you build that behavior manually.
// to get plase name fron api
/**
 * 
 *   Future<String?> getPlaceNameFromLatLng(double lat, double lon) async {
    final url = Uri.parse(
        'https://nominatim.openstreetmap.org/reverse?lat=$lat&lon=$lon&format=json');

    final response = await http.get(url, headers: {
      'User-Agent': 'FlutterApp' // Required by Nominatim usage policy
    });

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['display_name'];
    } else {
      return null;
    }
  }
 */
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Map Example"),
        centerTitle: true,
      ),
      body: FlutterMap(
        options: MapOptions(
          initialCenter: const LatLng(30.0459, 31.2243),
          initialZoom: 14,
          onTap: (_, __) {
            setState(() {
              selectedPoint = null;
              selectedTitle = null;
            });
          },
        ),
        children: [
          TileLayer(
            // this is for map type
            // Map tile URLs — similar to Google MapType options
            // final Map<String, String> mapTypes = {
            //   // 🗺️ Normal map (like Google MapType.normal)
            //   // - Shows regular street map with roads and labels
            //   // - Uses free OpenStreetMap tiles
            //   'normal': 'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',

            //   // 🛰️ Satellite map (like Google MapType.satellite)
            //   // - Displays satellite imagery of the earth
            //   // - Provided by Esri’s ArcGIS online service
            //   'satellite':
            //       'https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}',

            //   // ⛰️ Terrain map (like Google MapType.terrain)
            //   // - Highlights elevation and topographic features (mountains, hills, etc.)
            //   // - Uses OpenTopoMap tiles
            //   'terrain': 'https://{s}.tile.opentopomap.org/{z}/{x}/{y}.png',
            // };
            urlTemplate:
                "https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}",
            // 'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
            subdomains: const ['a', 'b', 'c'],
          ),

          PolygonLayer(
            polygons: [
              Polygon(
                // 📍 List of LatLng points that form the polygon boundary
                points: const [
                  LatLng(30.0500, 31.2300),
                  LatLng(30.0561, 31.2394),
                  LatLng(30.0444, 31.2357),
                  LatLng(30.0459, 31.2243)
                ],

                // 🔹 Border color — same as strokeColor in Google Maps
                borderColor: Colors.purple,

                // 🔹 Border width — same as strokeWidth in Google Maps
                borderStrokeWidth: 3.0,

                // 🔹 Fill color — like fillColor in Google Maps
                color: Colors.purple.withOpacity(0.3),

                // 🔹 If true, fills the polygon interior (default: true)
                isFilled: true,
              ),
            ],
          ),

          /// All markers
          MarkerLayer(
            markers: [
              for (var place in places)
                Marker(
                  point: place["point"],
                  width: 40,
                  height: 40,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedPoint = place["point"];
                        selectedTitle = getPlaceName(place["point"]);
                      });
                    },
                    child: const Icon(
                      Icons.location_on,
                      color: Colors.red,
                      size: 40,
                    ),
                  ),
                ),

              // custom marker child of it image
              Marker(
                point: const LatLng(30.0131, 31.2089),
                width: 40,
                height: 40,
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedPoint = const LatLng(30.0131, 31.2089);
                      selectedTitle = getPlaceName(const LatLng(30.0131, 31.2089));
                    });
                  },
                  child: Container(
                    width: 60,
                    height: 60,
                    color: Colors.white, // helps to see area
                    child: Image.asset('assets/images/Hi.png'),
                  ),
                ),
              ),

              /// Info window (shows only when marker is tapped)
              if (selectedPoint != null && selectedTitle != null)
                Marker(
                  point: LatLng(
                    selectedPoint!.latitude + 0.0005,
                    selectedPoint!.longitude,
                  ),
                  width: 140,
                  height: 50,
                  child: Column(
                    children: [
                      Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: const [
                              BoxShadow(color: Colors.black26, blurRadius: 4),
                            ],
                          ),
                          child: Column(
                            children: [
                              Text(
                                selectedTitle!,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                    fontSize: 14, color: Colors.black87),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                places
                                        .firstWhere((place) =>
                                            place["title"] ==
                                            selectedTitle)["desc"]
                                        .toString()
                                        .substring(0, 20) +
                                    '...',
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                    fontSize: 10, color: Colors.black54),
                              )
                            ],
                          )),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:map_app/Maps/presentation/SearchMapScreen_Camera.dart';
import 'package:map_app/Maps/presentation/page/maps.dart';
import 'package:map_app/Maps/presentation/page/maps2.dart';
import 'package:map_app/Maps/presentation/page/markerinfo.dart';
import 'package:map_app/map_route/presentation/route_map_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home:
          // MapScreen()
          //  Maps2Screen(),
          // MarkerinfoScreen(),
          RouteMapScreen(),
      // SearchMapScreenCamera()
    );
  }
}

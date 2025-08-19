import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MapView extends StatefulWidget {
  const MapView({super.key});

  @override
  State<MapView> createState() => _MapViewState();
}

class _MapViewState extends State<MapView> {
  final workspaces = [
    {"name": "Innerspace", "lat": 9.9312, "lng": 76.2673}, // Bangalore
    {"name": "Downtown", "lat": 13.0827, "lng": 80.2707}, // Chennai
    {"name": "Startup Hub", "lat": 19.0760, "lng": 72.8777}, // Mumbai
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Workspaces Map"), centerTitle: true),
      body: FlutterMap(
        options: MapOptions(
          initialCenter: LatLng(15.3173, 75.7139), // Centered on India
          initialZoom: 5,
        ),
        children: [
          // Map tiles from OpenStreetMap (Free, no API key)
          TileLayer(
            urlTemplate:
                'https://{s}.basemaps.cartocdn.com/rastertiles/voyager/{z}/{x}/{y}{r}.png',
            subdomains: const ['a', 'b', 'c'],
            userAgentPackageName: 'com.example.app',
          ),

          // Marker layer for workspaces
          MarkerLayer(
            markers: workspaces.map((ws) {
              return Marker(
                point: LatLng(ws["lat"] as double, ws["lng"] as double),
                width: 80,
                height: 80,
                child: Column(
                  children: [
                    const Icon(Icons.location_on, color: Colors.red, size: 40),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 2,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(6),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 4,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                      child: Text(
                        ws["name"] as String,
                        style: const TextStyle(fontSize: 10),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

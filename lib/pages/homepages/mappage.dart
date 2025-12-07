import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:mapharma/tools/color.dart';


class MapScreen extends StatefulWidget {
  final List<String> nomDrugstores;
  final List<LatLng> localisation; 
  const MapScreen({super.key, required this.nomDrugstores,required this.localisation});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

  class _MapScreenState extends State<MapScreen> {
    final MapController _mapController = MapController();
    LatLng? _myPosition;
    List<Marker> _marker = [];

    // Fonction pour afficher la position initiale du marqueur
    void _showCurrentLocation() async {
      // Récupérer la position actuelle de l'utilisateur
      Position userPosition = await Geolocator.getCurrentPosition(
        locationSettings: LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );
       if (!mounted) return;
      _myPosition = LatLng(userPosition.latitude, userPosition.longitude);
      _mapController.move(_myPosition!, 14.0);

      List<LatLng> allLocations = [ _myPosition!, ...widget.localisation ];

      // Créer les marqueurs pour chaque position
      setState(() {
        _marker = [];

        for (int i = 0; i < allLocations.length; i++) {
          LatLng location = allLocations[i];
          bool isUserLocation = location == _myPosition;

          _marker.add(
            Marker(
              width: 120.0,
              height: 60.0,
              point: location,
              child: Column(
                children: [
                  Icon(
                    isUserLocation ? Icons.gps_fixed : Icons.location_on,
                    color: isUserLocation ? Colors.red : primaryColor,
                    size: 30,
                  ),
                  if (!isUserLocation && i - 1 < widget.nomDrugstores.length)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                      decoration: BoxDecoration(
                        color: thirdColor,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        widget.nomDrugstores[i - 1], 
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        softWrap: false,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: fourthColor,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          );
        }
      });

    }



  // Fonction pour zoomer sur la carte
  void _zoomIn() {
    _mapController.move(_mapController.camera.center, _mapController.camera.zoom + 1);
  }

  // Fonction pour dézoomer sur la carte
  void _zoomOut() {
    _mapController.move(_mapController.camera.center, _mapController.camera.zoom - 1);
  }

  // Fonction pour revenir à la position d'origine du marqueur
  void _resetToMarker() {
    if (_myPosition != null) {
      _mapController.move(_myPosition!, 15.0);
    }
  }

  @override
  void initState() {
      super.initState();
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        await _checkPermission();
        _showCurrentLocation();
      });
    }

    Future<void> _checkPermission() async {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        await Geolocator.openLocationSettings();
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return;
      }
    }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialZoom: 14.0,
              onTap: (tapPosition, point) {},
            ),
            children: [
              TileLayer(
                urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
              ),
              MarkerLayer(
                markers: _marker,
              ),
            ],
          ),
          // Ajout des boutons de zoom et de recentrage
          Positioned(
            top: 20.0,
            right: 10.0,
            child: Column(
              children: [
                FloatingActionButton(
                  heroTag: null, 
                  mini: true,
                  onPressed: _zoomIn,
                  child: const Icon(Icons.zoom_in),
                ),
                const SizedBox(height: 10),
                FloatingActionButton(
                  heroTag: null, 
                  mini: true,
                  onPressed: _zoomOut,
                  child: const Icon(Icons.zoom_out),
                ),
                const SizedBox(height: 10),
                FloatingActionButton(
                  heroTag: null, 
                  mini: true,
                  onPressed: _resetToMarker,
                  child: const Icon(Icons.my_location),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

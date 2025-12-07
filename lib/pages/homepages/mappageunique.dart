import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:mapharma/tools/color.dart';

class MapScreenUnique extends StatefulWidget {
  final String nom;
  final LatLng localisation; 
  const MapScreenUnique({super.key,required this.nom, required this.localisation});

  @override
  State<MapScreenUnique> createState() => _MapScreenUniqueState();
}

class _MapScreenUniqueState extends State<MapScreenUnique> {
  final MapController _mapController = MapController();
  LatLng? _myPosition;
  List<Marker> _marker = [];

  // Fonction pour afficher la position initiale du marqueur
  void _showCurrentLocation() {
    LatLng rucheLocalisation = widget.localisation;
    _mapController.move(rucheLocalisation, 15.0);
    setState(() {
      _myPosition = rucheLocalisation;
      _marker = [
        Marker(
          width: 80.0,
          height: 80.0,
          point: _myPosition!,
          child: Column(
            children: [
              Icon(
                Icons.location_on,
                color: primaryColor,
                size: 40,
              ),
              Container(
                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                      decoration: BoxDecoration(
                        color: thirdColor,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        widget.nom, 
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
      ];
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
    // Obtenir la position actuelle dès que l'écran est chargé
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showCurrentLocation();
    });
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

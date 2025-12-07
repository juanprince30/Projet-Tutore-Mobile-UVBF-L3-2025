
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mapharma/tools/checkconnexion.dart'; 

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final NetworkService _networkService = NetworkService();
  late StreamSubscription<bool> _subscription;
  bool _isConnected = true;
  bool _snackBarVisible = false;

  @override
  void initState() {
    super.initState();
    _subscription = _networkService.connectionStream.listen((connected) {
      if (!connected && !_snackBarVisible) {
        _showPersistentSnackbar("Pas de connexion Internet", Colors.red);
      } else if (connected && _snackBarVisible) {
        _showTemporarySnackbar("Connexion rétablie", Colors.green);
      }
      _isConnected = connected;
    });
  }

  void _showPersistentSnackbar(String message, Color color) {
    _snackBarVisible = true;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        duration: const Duration(days: 1), // persistant
      ),
    );
  }

  void _showTemporarySnackbar(String message, Color color) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    _snackBarVisible = false;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  void dispose() {
    _subscription.cancel();
    _networkService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Vérification Connexion")),
      body: Center(
        child: Text(_isConnected ? "Connecté à Internet" : "Hors Ligne"),
      ),
    );
  }
}

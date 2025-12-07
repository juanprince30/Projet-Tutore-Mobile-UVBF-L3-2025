import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:mapharma/tools/checkconnexion.dart';
import 'package:mapharma/main.dart';

mixin NetworkAwareState<T extends StatefulWidget> on State<T> {
  late StreamSubscription<bool> _subscription;
  final NetworkService _networkService = NetworkService();

  @override
  void initState() {
    super.initState();
    _subscription = _networkService.connectionStream.listen((connected) async {
      if (!connected) {
        _showPersistentSnackbar("Pas de connexion Internet", Colors.red);
      } else if (connected) {
        await _hideSnackbarThenShowGreen();
      }
    });
  }

  void _showPersistentSnackbar(String message, Color color) {
    scaffoldMessengerKey.currentState?.hideCurrentSnackBar();
    scaffoldMessengerKey.currentState?.showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        duration: const Duration(days: 1),
      ),
    );
  }

  Future<void> _hideSnackbarThenShowGreen() async {
    final messenger = scaffoldMessengerKey.currentState;
    messenger?.hideCurrentSnackBar();
    await Future.delayed(const Duration(milliseconds: 300)); 
    messenger?.showSnackBar(
      const SnackBar(
        content: Text("Connecter a Internet"),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  void dispose() {
    scaffoldMessengerKey.currentState?.hideCurrentSnackBar();
    _subscription.cancel();
    _networkService.dispose();
    super.dispose();
  }
}

Future<bool> hasConnection() async {
  try {
    final result = await InternetAddress.lookup('google.com');
    final connected = result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    return connected;
  } catch (e) {
    return false;
  }
}


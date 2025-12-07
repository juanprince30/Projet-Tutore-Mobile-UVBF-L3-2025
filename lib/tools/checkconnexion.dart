import 'dart:async';
import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';

class NetworkService {
  final Connectivity _connectivity = Connectivity();
  final StreamController<bool> _connectionStreamController = StreamController<bool>.broadcast();

  NetworkService() {
    _connectivity.onConnectivityChanged.listen((_) => _checkConnection());
    _checkConnection(); // Vérification initiale
  }

  Stream<bool> get connectionStream => _connectionStreamController.stream;

  Future<void> _checkConnection() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      _connectionStreamController.add(result.isNotEmpty && result[0].rawAddress.isNotEmpty);
    } catch (_) {
      if (!_connectionStreamController.isClosed) {
        _connectionStreamController.add(false);
      }
      
    }
  }

  void dispose() {
    _connectionStreamController.close();
  }
}

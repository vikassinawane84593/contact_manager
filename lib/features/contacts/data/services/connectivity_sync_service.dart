
import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';

import 'sync_service.dart';

class ConnectivitySyncService {
  final Connectivity connectivity;
  final SyncService syncService;

  StreamSubscription<List<ConnectivityResult>>? _subscription;

  ConnectivitySyncService({
    required this.connectivity,
    required this.syncService,
  });

  void startListening() {
    _subscription = connectivity.onConnectivityChanged.listen(
          (results) {
        final isConnected = results.any(
              (result) => result != ConnectivityResult.none,
        );

        if (isConnected) {
          syncService.syncPendingOperations();
        }
      },
    );
  }

  Future<void> dispose() async {
    await _subscription?.cancel();
  }
}

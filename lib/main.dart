
import 'package:contact_manager/core/di/njection.dart';
import 'package:contact_manager/features/contacts/presentation/screens/contacts_screen.dart';
import 'package:contact_manager/features/contacts/data/services/connectivity_sync_service.dart';

import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive local database
  await Hive.initFlutter();

  // Initialize Dependency Injection
  setupDependencies();

  // Start automatic internet sync
  getIt<ConnectivitySyncService>().startListening();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ContactsPage(),
    );
  }
}

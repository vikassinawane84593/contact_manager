import 'package:contact_manager/core/di/njection.dart';
import 'package:contact_manager/features/contacts/presentation/screens/contacts_screen.dart';
import 'package:flutter/material.dart';



void main() {
  setupDependencies();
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
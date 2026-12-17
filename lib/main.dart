import 'package:contact_manager/core/di/njection.dart';
import 'package:flutter/material.dart';

void main() {
  setupDependencies();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Contacts Manager',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Contacts Manager'),
        ),
        body: const Center(
          child: Text('Welcome to Contacts Manager'),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../../data/models/contact_model.dart';

class ContactDetailsPage extends StatelessWidget {
  final ContactModel contact;

  const ContactDetailsPage({
    super.key,
    required this.contact,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact Details'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CircleAvatar(
              radius: 60,
              backgroundImage: contact.image.isNotEmpty
                  ? NetworkImage(contact.image)
                  : null,
              child: contact.image.isEmpty
                  ? const Icon(Icons.person, size: 60)
                  : null,
            ),

            const SizedBox(height: 20),

            Text(
              contact.fullName,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.email, color: Colors.blue),
                    title: const Text('Email'),
                    subtitle: Text(contact.email),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.phone, color: Colors.blue),
                    title: const Text('Phone'),
                    subtitle: Text(contact.phone),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.person, color: Colors.blue),
                    title: const Text('First Name'),
                    subtitle: Text(contact.firstName),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.person_outline, color: Colors.blue),
                    title: const Text('Last Name'),
                    subtitle: Text(contact.lastName),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.numbers, color: Colors.blue),
                    title: const Text('Contact ID'),
                    subtitle: Text(contact.id.toString()),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/contact_model.dart';
import '../bloc/contacts_block.dart';
import '../bloc/contacts_event.dart';
import 'contact_form_page.dart';

class ContactDetailsPage extends StatelessWidget {
  final ContactModel contact;

  const ContactDetailsPage({
    super.key,
    required this.contact,
  });

  Future<void> _editContact(BuildContext context) async {
    final updatedContact = await Navigator.push<ContactModel>(
      context,
      MaterialPageRoute(
        builder: (_) => ContactFormPage(contact: contact),
      ),
    );

    if (updatedContact != null && context.mounted) {
      context.read<ContactsBloc>().add(UpdateContact(updatedContact));
      Navigator.pop(context);
    }
  }

  Future<void> _deleteContact(BuildContext context) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Contact?'),
        content: Text('Are you sure you want to delete ${contact.fullName}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirm == true && context.mounted) {
      context.read<ContactsBloc>().add(DeleteContact(contact.id));
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact Details'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            tooltip: 'Edit Contact',
            icon: const Icon(Icons.edit),
            onPressed: () => _editContact(context),
          ),
          IconButton(
            tooltip: 'Delete Contact',
            icon: const Icon(Icons.delete),
            onPressed: () => _deleteContact(context),
          ),
        ],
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

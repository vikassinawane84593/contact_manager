import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../bloc/contacts_bloc.dart';
import '../bloc/contacts_event.dart';
import '../bloc/contacts_state.dart';

class ContactsPage extends StatelessWidget {
  const ContactsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ContactsBloc>()..add(LoadContacts()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Contacts Manager'),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
        body: BlocBuilder<ContactsBloc, ContactsState>(
          builder: (context, state) {
            if (state is ContactsLoading) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (state is ContactsError) {
              return Center(
                child: Text(state.message),
              );
            }

            if (state is ContactsLoaded) {
              return ListView.builder(
                itemCount: state.contacts.length,
                itemBuilder: (context, index) {
                  final contact = state.contacts[index];

                  return ListTile(
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(contact.image),
                    ),
                    title: Text(contact.fullName),
                    subtitle: Text(
                      '${contact.email}\n${contact.phone}',
                    ),
                    isThreeLine: true,
                  );
                },
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}
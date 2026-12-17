
import 'package:contact_manager/core/di/njection.dart';
import 'package:contact_manager/features/contacts/presentation/bloc/contacts_block.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/contacts_event.dart';
import '../bloc/contacts_state.dart';

class ContactsPage extends StatelessWidget {
  const ContactsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ContactsBloc>()..add(LoadContacts()),
      child: const ContactsView(),
    );
  }
}

class ContactsView extends StatefulWidget {
  const ContactsView({super.key});

  @override
  State<ContactsView> createState() => _ContactsViewState();
}

class _ContactsViewState extends State<ContactsView> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();

    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    final position = _scrollController.position;

    if (position.pixels >= position.maxScrollExtent - 200) {
      context.read<ContactsBloc>().add(LoadMoreContacts());
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(state.message),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      context.read<ContactsBloc>().add(LoadContacts());
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (state is ContactsLoaded) {

            if (state.contacts.isEmpty) {
              return const Center(
                child: Text('No contacts found'),
              );
            }

            return RefreshIndicator(
              onRefresh: () async {
                final bloc = context.read<ContactsBloc>();

                final future = bloc.stream.firstWhere(
                      (newState) =>
                  newState is ContactsLoaded ||
                      newState is ContactsError,
                );

                bloc.add(LoadContacts());

                await future;
              },

              child: ListView.builder(
                controller: _scrollController,
                physics: const AlwaysScrollableScrollPhysics(),

                itemCount: state.contacts.length +
                    (state.isLoadingMore ? 1 : 0),

                itemBuilder: (context, index) {

                  if (index == state.contacts.length) {
                    return const Padding(
                      padding: EdgeInsets.all(20),
                      child: Center(
                        child: CircularProgressIndicator(),
                      ),
                    );
                  }

                  final contact = state.contacts[index];

                  return ListTile(
                    leading: CircleAvatar(
                      backgroundImage: contact.image.isNotEmpty
                          ? NetworkImage(contact.image)
                          : null,
                      child: contact.image.isEmpty
                          ? const Icon(Icons.person)
                          : null,
                    ),

                    title: Text(
                      contact.fullName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),

                    subtitle: Text(
                      '${contact.email}\n${contact.phone}',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),

                    isThreeLine: true,
                  );
                },
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}

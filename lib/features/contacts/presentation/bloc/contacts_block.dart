
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/contact_model.dart';
import '../../domain/repositories/contacts_repository.dart';
import 'contacts_event.dart';
import 'contacts_state.dart';

class ContactsBloc extends Bloc<ContactsEvent, ContactsState> {
  final ContactsRepository repository;

  int currentPage = 0;
  final int pageSize = 10;

  ContactsBloc(this.repository) : super(ContactsInitial()) {
    on<LoadContacts>(_onLoadContacts);
    on<LoadMoreContacts>(_onLoadMoreContacts);
    on<SearchContacts>(_onSearchContacts);
    on<AddContact>(_onAddContact);
  }

  // Load Contacts
  Future<void> _onLoadContacts(
      LoadContacts event,
      Emitter<ContactsState> emit,
      ) async {
    emit(ContactsLoading());

    try {
      currentPage = 0;

      final contacts = await repository.getContacts(
        limit: pageSize,
        skip: 0,
      );

      emit(
        ContactsLoaded(
          contacts: contacts,
          hasMore: contacts.length == pageSize,
        ),
      );
    } catch (e) {
      emit(ContactsError(e.toString()));
    }
  }

  // Load More Contacts (Pagination)
  Future<void> _onLoadMoreContacts(
      LoadMoreContacts event,
      Emitter<ContactsState> emit,
      ) async {
    if (state is! ContactsLoaded) return;

    final currentState = state as ContactsLoaded;

    if (!currentState.hasMore || currentState.isLoadingMore) {
      return;
    }

    emit(
      ContactsLoaded(
        contacts: currentState.contacts,
        hasMore: currentState.hasMore,
        isLoadingMore: true,
      ),
    );

    try {
      currentPage++;

      final newContacts = await repository.getContacts(
        limit: pageSize,
        skip: currentPage * pageSize,
      );

      emit(
        ContactsLoaded(
          contacts: [
            ...currentState.contacts,
            ...newContacts,
          ],
          hasMore: newContacts.length == pageSize,
        ),
      );
    } catch (e) {
      currentPage--;

      emit(
        ContactsLoaded(
          contacts: currentState.contacts,
          hasMore: currentState.hasMore,
        ),
      );
    }
  }

  // Search Contacts
  Future<void> _onSearchContacts(
      SearchContacts event,
      Emitter<ContactsState> emit,
      ) async {
    emit(ContactsLoading());

    try {
      final contacts = await repository.searchContacts(event.query);

      emit(
        ContactsLoaded(
          contacts: contacts,
          hasMore: false,
        ),
      );
    } catch (e) {
      emit(ContactsError(e.toString()));
    }
  }

  // Add Contact and Save in Hive
  Future<void> _onAddContact(
      AddContact event,
      Emitter<ContactsState> emit,
      ) async {
    try {
      await repository.addContact(event.contact);

      if (state is ContactsLoaded) {
        final currentState = state as ContactsLoaded;

        emit(
          ContactsLoaded(
            contacts: [
              event.contact,
              ...currentState.contacts,
            ],
            hasMore: currentState.hasMore,
          ),
        );
      }
    } catch (e) {
      emit(ContactsError('Contact save failed: $e'));
    }
  }
}

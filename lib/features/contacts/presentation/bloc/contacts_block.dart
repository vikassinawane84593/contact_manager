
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
    on<UpdateContact>(_onUpdateContact);
    on<DeleteContact>(_onDeleteContact);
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

  // Load More Contacts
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

  // Add Contact
  Future<void> _onAddContact(
      AddContact event,
      Emitter<ContactsState> emit,
      ) async {
    try {
      await repository.addContact(event.contact);

      final List<ContactModel> currentContacts =
      state is ContactsLoaded
          ? (state as ContactsLoaded).contacts
          : <ContactModel>[];

      emit(
        ContactsLoaded(
          contacts: [
            event.contact,
            ...currentContacts,
          ],
          hasMore: false,
        ),
      );
    } catch (e) {
      emit(ContactsError('Add failed: $e'));
    }
  }

  // Update Contact
  Future<void> _onUpdateContact(
      UpdateContact event,
      Emitter<ContactsState> emit,
      ) async {
    try {
      await repository.updateContact(event.contact);

      final List<ContactModel> currentContacts =
      state is ContactsLoaded
          ? (state as ContactsLoaded).contacts
          : <ContactModel>[];

      final List<ContactModel> updatedContacts =
      currentContacts.map((contact) {
        return contact.id == event.contact.id
            ? event.contact
            : contact;
      }).toList();

      emit(
        ContactsLoaded(
          contacts: updatedContacts,
          hasMore: false,
        ),
      );
    } catch (e) {
      emit(ContactsError('Update failed: $e'));
    }
  }

  // Delete Contact
  Future<void> _onDeleteContact(
      DeleteContact event,
      Emitter<ContactsState> emit,
      ) async {
    try {
      await repository.deleteContact(event.id);

      final List<ContactModel> currentContacts =
      state is ContactsLoaded
          ? (state as ContactsLoaded).contacts
          : <ContactModel>[];

      final List<ContactModel> updatedContacts =
      currentContacts
          .where((contact) => contact.id != event.id)
          .toList();

      emit(
        ContactsLoaded(
          contacts: updatedContacts,
          hasMore: false,
        ),
      );
    } catch (e) {
      emit(ContactsError('Delete failed: $e'));
    }
  }
}

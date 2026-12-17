import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/contacts_repository.dart';
import 'contacts_event.dart';
import 'contacts_state.dart';

class ContactsBloc extends Bloc<ContactsEvent, ContactsState> {
  final ContactsRepository repository;

  static const int pageSize = 10;

  int skip = 0;

  ContactsBloc(this.repository) : super(ContactsInitial()) {
    on<LoadContacts>((event, emit) async {
      emit(ContactsLoading());

      try {
        skip = 0;

        final contacts = await repository.getContacts(
          limit: pageSize,
          skip: skip,
        );

        skip = contacts.length;

        emit(ContactsLoaded(
          contacts: contacts,
          hasMore: contacts.length == pageSize,
        ));
      } catch (e) {
        emit(ContactsError(e.toString()));
      }
    });

    on<LoadMoreContacts>((event, emit) async {
      if (state is! ContactsLoaded) return;

      final currentState = state as ContactsLoaded;

      if (!currentState.hasMore || currentState.isLoadingMore) {
        return;
      }

      emit(ContactsLoaded(
        contacts: currentState.contacts,
        hasMore: currentState.hasMore,
        isLoadingMore: true,
      ));

      try {
        final newContacts = await repository.getContacts(
          limit: pageSize,
          skip: skip,
        );

        skip += newContacts.length;

        emit(ContactsLoaded(
          contacts: [
            ...currentState.contacts,
            ...newContacts,
          ],
          hasMore: newContacts.length == pageSize,
        ));
      } catch (e) {
        emit(ContactsLoaded(
          contacts: currentState.contacts,
          hasMore: currentState.hasMore,
        ));
      }
    });
  }
}
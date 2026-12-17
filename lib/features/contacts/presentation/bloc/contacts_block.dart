

import 'dart:async';

import 'package:contact_manager/features/contacts/domain/repositories/contacts_repository.dart';
import 'package:contact_manager/features/contacts/presentation/bloc/contacts_event.dart';
import 'package:contact_manager/features/contacts/presentation/bloc/contacts_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ContactsBloc extends Bloc<ContactsEvent, ContactsState> {
  final ContactsRepository repository;

  static const int pageSize = 10;

  int skip = 0;

  Timer? _debounceTimer;

  ContactsBloc(this.repository) : super(ContactsInitial()) {
    // Load contacts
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

    // Load more contacts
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

    // Search contacts with debounce
    on<SearchContacts>((event, emit) async {
      _debounceTimer?.cancel();

      final completer = Completer<void>();

      _debounceTimer = Timer(
        const Duration(milliseconds: 400),
            () async {
          try {
            emit(ContactsLoading());

            final results = await repository.searchContacts(
              event.query,
            );

            emit(ContactsLoaded(
              contacts: results,
              hasMore: false,
            ));
          } catch (e) {
            emit(ContactsError(e.toString()));
          }

          completer.complete();
        },
      );

      await completer.future;
    });
  }

  @override
  Future<void> close() {
    _debounceTimer?.cancel();
    return super.close();
  }
}

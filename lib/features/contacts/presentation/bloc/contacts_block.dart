import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/contacts_repository.dart';
import 'contacts_event.dart';
import 'contacts_state.dart';

class ContactsBloc extends Bloc<ContactsEvent, ContactsState> {
  final ContactsRepository repository;

  ContactsBloc(this.repository) : super(ContactsInitial()) {
    on<LoadContacts>((event, emit) async {
      emit(ContactsLoading());

      try {
        final contacts = await repository.getContacts(
          limit: 10,
          skip: 0,
        );

        emit(ContactsLoaded(contacts));
      } catch (e) {
        emit(ContactsError(e.toString()));
      }
    });
  }
}
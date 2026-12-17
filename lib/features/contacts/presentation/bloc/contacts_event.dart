
import 'package:equatable/equatable.dart';

import '../../data/models/contact_model.dart';

abstract class ContactsEvent extends Equatable {
  const ContactsEvent();

  @override
  List<Object?> get props => [];
}

// Load contacts
class LoadContacts extends ContactsEvent {}

// Load more contacts
class LoadMoreContacts extends ContactsEvent {}

// Search contacts
class SearchContacts extends ContactsEvent {
  final String query;

  const SearchContacts(this.query);

  @override
  List<Object?> get props => [query];
}

// Add contact
class AddContact extends ContactsEvent {
  final ContactModel contact;

  const AddContact(this.contact);

  @override
  List<Object?> get props => [contact];
}


import 'package:equatable/equatable.dart';

abstract class ContactsEvent extends Equatable {
  const ContactsEvent();

  @override
  List<Object?> get props => [];
}

// First page load
class LoadContacts extends ContactsEvent {}

// Load next page
class LoadMoreContacts extends ContactsEvent {}

// Search contacts
class SearchContacts extends ContactsEvent {
  final String query;

  const SearchContacts(this.query);

  @override
  List<Object?> get props => [query];
}

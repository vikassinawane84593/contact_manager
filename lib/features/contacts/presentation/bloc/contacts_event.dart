
import 'package:equatable/equatable.dart';
import '../../data/models/contact_model.dart';

abstract class ContactsEvent extends Equatable {
  const ContactsEvent();

  @override
  List<Object?> get props => [];
}

class LoadContacts extends ContactsEvent {}

class LoadMoreContacts extends ContactsEvent {}

class SearchContacts extends ContactsEvent {
  final String query;

  const SearchContacts(this.query);

  @override
  List<Object?> get props => [query];
}

class AddContact extends ContactsEvent {
  final ContactModel contact;

  const AddContact(this.contact);

  @override
  List<Object?> get props => [contact];
}

class UpdateContact extends ContactsEvent {
  final ContactModel contact;

  const UpdateContact(this.contact);

  @override
  List<Object?> get props => [contact];
}

class DeleteContact extends ContactsEvent {
  final int id;

  const DeleteContact(this.id);

  @override
  List<Object?> get props => [id];
}

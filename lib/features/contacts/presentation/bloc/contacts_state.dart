import '../../data/models/contact_model.dart';

abstract class ContactsState {}

class ContactsInitial extends ContactsState {}

class ContactsLoading extends ContactsState {}

class ContactsLoaded extends ContactsState {
  final List<ContactModel> contacts;
  final bool hasMore;
  final bool isLoadingMore;

  ContactsLoaded({
    required this.contacts,
    this.hasMore = true,
    this.isLoadingMore = false,
  });
}

class ContactsError extends ContactsState {
  final String message;

  ContactsError(this.message);
}
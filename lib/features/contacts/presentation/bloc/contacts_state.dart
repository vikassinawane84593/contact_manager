
import 'package:equatable/equatable.dart';

import '../../data/models/contact_model.dart';

abstract class ContactsState extends Equatable {
  const ContactsState();

  @override
  List<Object?> get props => [];
}

class ContactsInitial extends ContactsState {}

class ContactsLoading extends ContactsState {}

class ContactsLoaded extends ContactsState {
  final List<ContactModel> contacts;
  final bool hasMore;
  final bool isLoadingMore;

  const ContactsLoaded({
    required this.contacts,
    required this.hasMore,
    this.isLoadingMore = false,
  });

  @override
  List<Object?> get props => [
    contacts,
    hasMore,
    isLoadingMore,
  ];
}

class ContactsError extends ContactsState {
  final String message;

  const ContactsError(this.message);

  @override
  List<Object?> get props => [message];
}

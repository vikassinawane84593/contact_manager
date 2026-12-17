
import 'package:contact_manager/features/contacts/data/datasources/contacts_remote_datasource.dart';
import 'package:contact_manager/features/contacts/data/models/contact_model.dart';

import '../../domain/repositories/contacts_repository.dart';


class ContactsRepositoryImpl implements ContactsRepository {
  final ContactsRemoteDatasource datasource;

  ContactsRepositoryImpl(this.datasource);

  // Get paginated contacts
  @override
  Future<List<ContactModel>> getContacts({
    required int limit,
    required int skip,
  }) {
    return datasource.getContacts(
      limit: limit,
      skip: skip,
    );
  }

  // Search contacts
  @override
  Future<List<ContactModel>> searchContacts(String query) {
    return datasource.searchContacts(query);
  }
}

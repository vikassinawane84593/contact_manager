import 'package:contact_manager/features/contacts/data/datasources/contacts_remote_datasource.dart';
import 'package:contact_manager/features/contacts/data/models/contact_model.dart';

import '../../domain/repositories/contacts_repository.dart';

class ContactsRepositoryImpl implements ContactsRepository {
  final ContactsRemoteDatasource datasource;

  ContactsRepositoryImpl(this.datasource);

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
}
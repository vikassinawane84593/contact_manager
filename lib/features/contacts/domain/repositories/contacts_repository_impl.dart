
import 'package:contact_manager/features/contacts/data/datasources/contacts_local_datasource.dart';
import 'package:contact_manager/features/contacts/data/datasources/contacts_remote_datasource.dart';
import 'package:contact_manager/features/contacts/data/models/contact_model.dart';


import '../../domain/repositories/contacts_repository.dart';

class ContactsRepositoryImpl implements ContactsRepository {
  final ContactsRemoteDatasource remoteDatasource;
  final ContactsLocalDatasource localDatasource;

  ContactsRepositoryImpl(
      this.remoteDatasource,
      this.localDatasource,
      );

  @override
  Future<List<ContactModel>> getContacts({
    required int limit,
    required int skip,
  }) async {
    try {
      final contacts = await remoteDatasource.getContacts(
        limit: limit,
        skip: skip,
      );

      if (skip == 0) {
        await localDatasource.saveContacts(contacts);
      }

      return contacts;
    } catch (e) {
      return await localDatasource.getContacts();
    }
  }

  @override
  Future<List<ContactModel>> searchContacts(String query) async {
    try {
      return await remoteDatasource.searchContacts(query);
    } catch (e) {
      final contacts = await localDatasource.getContacts();

      return contacts.where((contact) {
        return contact.fullName.toLowerCase().contains(query.toLowerCase()) ||
            contact.email.toLowerCase().contains(query.toLowerCase());
      }).toList();
    }
  }

  @override
  Future<void> addContact(ContactModel contact) async {
    await localDatasource.addContact(contact);
  }

  @override
  Future<void> updateContact(ContactModel contact) async {
    await localDatasource.updateContact(contact);
  }

  @override
  Future<void> deleteContact(int id) async {
    await localDatasource.deleteContact(id);
  }
}

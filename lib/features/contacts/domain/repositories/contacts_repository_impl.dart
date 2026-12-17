
import 'package:contact_manager/features/contacts/data/datasources/contacts_remote_datasource.dart';
import 'package:contact_manager/features/contacts/data/datasources/contacts_local_datasource.dart';
import 'package:contact_manager/features/contacts/data/datasources/sync_queue_datasource.dart';
import 'package:contact_manager/features/contacts/data/models/contact_model.dart';
import 'package:contact_manager/features/contacts/data/models/sync_operation_model.dart';
import 'package:contact_manager/features/contacts/domain/repositories/contacts_repository.dart';

class ContactsRepositoryImpl implements ContactsRepository {
  final ContactsRemoteDatasource remoteDatasource;
  final ContactsLocalDatasource localDatasource;
  final SyncQueueDatasource syncQueueDatasource;

  ContactsRepositoryImpl(
      this.remoteDatasource,
      this.localDatasource,
      this.syncQueueDatasource,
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
      return localDatasource.getContacts();
    }
  }

  @override
  Future<List<ContactModel>> searchContacts(String query) async {
    try {
      return await remoteDatasource.searchContacts(query);
    } catch (e) {
      final contacts = await localDatasource.getContacts();

      return contacts.where((contact) {
        final search = query.toLowerCase();

        return contact.fullName.toLowerCase().contains(search) ||
            contact.email.toLowerCase().contains(search);
      }).toList();
    }
  }

  @override
  Future<void> addContact(ContactModel contact) async {
    await localDatasource.addContact(contact);

    await syncQueueDatasource.addOperation(
      SyncOperationModel(
        operationId: DateTime.now().microsecondsSinceEpoch.toString(),
        operationType: 'add',
        contactId: contact.id,
        data: contact.toJson(),
      ),
    );
  }

  @override
  Future<void> updateContact(ContactModel contact) async {
    await localDatasource.updateContact(contact);

    await syncQueueDatasource.addOperation(
      SyncOperationModel(
        operationId: DateTime.now().microsecondsSinceEpoch.toString(),
        operationType: 'update',
        contactId: contact.id,
        data: contact.toJson(),
      ),
    );
  }

  @override
  Future<void> deleteContact(int id) async {
    await localDatasource.deleteContact(id);

    await syncQueueDatasource.addOperation(
      SyncOperationModel(
        operationId: DateTime.now().microsecondsSinceEpoch.toString(),
        operationType: 'delete',
        contactId: id,
        data: {'id': id},
      ),
    );
  }
}


import '../../data/models/contact_model.dart';

abstract class ContactsRepository {
  Future<List<ContactModel>> getContacts({
    required int limit,
    required int skip,
  });

  Future<List<ContactModel>> searchContacts(String query);

  Future<void> addContact(ContactModel contact);

  Future<void> updateContact(ContactModel contact);

  Future<void> deleteContact(int id);
}


import '../../data/models/contact_model.dart';

abstract class ContactsRepository {
  // Get paginated contacts
  Future<List<ContactModel>> getContacts({
    required int limit,
    required int skip,
  });

  // Search contacts
  Future<List<ContactModel>> searchContacts(String query);
}

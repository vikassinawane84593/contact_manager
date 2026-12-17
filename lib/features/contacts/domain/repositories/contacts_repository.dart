
import 'package:contact_manager/features/contacts/data/models/contact_model.dart';

abstract class ContactsRepository {
  Future<List<ContactModel>> getContacts({
    required int limit,
    required int skip,
  });
}
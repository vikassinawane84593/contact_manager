
import 'package:hive_flutter/hive_flutter.dart';
import '../models/contact_model.dart';

class ContactsLocalDatasource {
  static const String boxName = 'contactsBox';

  Future<Box> get _box async {
    return Hive.openBox(boxName);
  }

  Future<void> saveContacts(List<ContactModel> contacts) async {
    final box = await _box;

    await box.put(
      'contacts',
      contacts.map((e) => e.toJson()).toList(),
    );
  }

  Future<List<ContactModel>> getContacts() async {
    final box = await _box;
    final List data = box.get('contacts', defaultValue: []);

    return data.map((item) {
      return ContactModel.fromJson(
        Map<String, dynamic>.from(item),
      );
    }).toList();
  }

  Future<void> addContact(ContactModel contact) async {
    final box = await _box;
    final List data = List.from(
      box.get('contacts', defaultValue: []),
    );

    data.insert(0, contact.toJson());

    await box.put('contacts', data);
  }

  Future<void> updateContact(ContactModel contact) async {
    final box = await _box;
    final List data = List.from(
      box.get('contacts', defaultValue: []),
    );

    final index = data.indexWhere(
          (item) => item['id'] == contact.id,
    );

    if (index != -1) {
      data[index] = contact.toJson();
    } else {
      data.insert(0, contact.toJson());
    }

    await box.put('contacts', data);
  }

  Future<void> deleteContact(int id) async {
    final box = await _box;
    final List data = List.from(
      box.get('contacts', defaultValue: []),
    );

    data.removeWhere((item) => item['id'] == id);

    await box.put('contacts', data);
  }

  Future<void> clearContacts() async {
    final box = await _box;
    await box.delete('contacts');
  }
}

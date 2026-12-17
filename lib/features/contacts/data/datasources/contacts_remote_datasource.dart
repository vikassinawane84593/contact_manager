
import 'package:dio/dio.dart';
import '../models/contact_model.dart';

class ContactsRemoteDatasource {
  final Dio dio;

  ContactsRemoteDatasource(this.dio);

  // Get paginated contacts
  Future<List<ContactModel>> getContacts({
    required int limit,
    required int skip,
  }) async {
    final response = await dio.get(
      '/users',
      queryParameters: {
        'limit': limit,
        'skip': skip,
      },
    );

    final List users = response.data['users'];

    return users.map((user) {
      return ContactModel.fromJson(user);
    }).toList();
  }

  // Search contacts by name or email
  Future<List<ContactModel>> searchContacts(
      String query,
      ) async {
    final response = await dio.get(
      '/users/search',
      queryParameters: {
        'q': query,
      },
    );

    final List users = response.data['users'];

    return users.map((user) {
      return ContactModel.fromJson(user);
    }).toList();
  }
}

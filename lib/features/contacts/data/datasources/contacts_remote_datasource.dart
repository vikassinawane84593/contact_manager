import 'package:dio/dio.dart';
import '../models/contact_model.dart';

class ContactsRemoteDatasource {
  final Dio dio;

  ContactsRemoteDatasource(this.dio);

  Future<List<ContactModel>> getContacts({
    required int limit,
    required int skip,
  }) async {
    final response = await dio.get(
      'https://dummyjson.com/users',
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
}
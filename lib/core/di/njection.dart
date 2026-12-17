import 'package:contact_manager/features/contacts/domain/repositories/contacts_repository_impl.dart';
import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';

import '../../features/contacts/data/datasources/contacts_remote_datasource.dart';
import '../../features/contacts/domain/repositories/contacts_repository.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  getIt.registerLazySingleton<Dio>(
        () => Dio(
      BaseOptions(
        baseUrl: 'https://dummyjson.com',
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ),
    ),
  );

  getIt.registerLazySingleton<ContactsRemoteDatasource>(
        () => ContactsRemoteDatasource(getIt<Dio>()),
  );

  getIt.registerLazySingleton<ContactsRepository>(
        () => ContactsRepositoryImpl(
      getIt<ContactsRemoteDatasource>(),
    ),
  );
}
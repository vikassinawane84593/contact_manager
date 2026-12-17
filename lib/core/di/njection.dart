

import 'package:contact_manager/features/contacts/data/datasources/contacts_remote_datasource.dart';
import 'package:contact_manager/features/contacts/domain/repositories/contacts_repository.dart';
import 'package:contact_manager/features/contacts/domain/repositories/contacts_repository_impl.dart';
import 'package:contact_manager/features/contacts/presentation/bloc/contacts_block.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setupDependencies() {

  // Dio
  getIt.registerLazySingleton<Dio>(
        () => Dio(
      BaseOptions(
        baseUrl: 'https://dummyjson.com',
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ),
    ),
  );

  // DataSource
  getIt.registerLazySingleton<ContactsRemoteDatasource>(
        () => ContactsRemoteDatasource(getIt<Dio>()),
  );

  // Repository
  getIt.registerLazySingleton<ContactsRepository>(
        () => ContactsRepositoryImpl(
      getIt<ContactsRemoteDatasource>(),
    ),
  );

  // BLoC
  getIt.registerFactory<ContactsBloc>(
        () => ContactsBloc(
      getIt<ContactsRepository>(),
    ),
  );
}
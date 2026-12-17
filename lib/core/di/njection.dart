
import 'package:contact_manager/features/contacts/data/datasources/contacts_remote_datasource.dart';
import 'package:contact_manager/features/contacts/data/datasources/contacts_local_datasource.dart';
import 'package:contact_manager/features/contacts/data/datasources/sync_queue_datasource.dart';

import 'package:contact_manager/features/contacts/data/services/sync_service.dart';
import 'package:contact_manager/features/contacts/data/services/connectivity_sync_service.dart';

import 'package:contact_manager/features/contacts/domain/repositories/contacts_repository.dart';
import 'package:contact_manager/features/contacts/domain/repositories/contacts_repository_impl.dart';

import 'package:contact_manager/features/contacts/presentation/bloc/contacts_block.dart';

import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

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

  // Remote DataSource
  getIt.registerLazySingleton<ContactsRemoteDatasource>(
        () => ContactsRemoteDatasource(
      getIt<Dio>(),
    ),
  );

  // Local Hive DataSource
  getIt.registerLazySingleton<ContactsLocalDatasource>(
        () => ContactsLocalDatasource(),
  );

  // Sync Queue DataSource
  getIt.registerLazySingleton<SyncQueueDatasource>(
        () => SyncQueueDatasource(),
  );

  // Sync Service
  getIt.registerLazySingleton<SyncService>(
        () => SyncService(
      dio: getIt<Dio>(),
      queueDatasource: getIt<SyncQueueDatasource>(),
    ),
  );

  // Connectivity Sync Service
  getIt.registerLazySingleton<ConnectivitySyncService>(
        () => ConnectivitySyncService(
      connectivity: Connectivity(),
      syncService: getIt<SyncService>(),
    ),
  );

  // Repository
  getIt.registerLazySingleton<ContactsRepository>(
        () => ContactsRepositoryImpl(
      getIt<ContactsRemoteDatasource>(),
      getIt<ContactsLocalDatasource>(),
      getIt<SyncQueueDatasource>(),
    ),
  );

  // BLoC
  getIt.registerFactory<ContactsBloc>(
        () => ContactsBloc(
      getIt<ContactsRepository>(),
    ),
  );
}

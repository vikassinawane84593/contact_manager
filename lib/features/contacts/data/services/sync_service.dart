
import 'dart:math';

import 'package:dio/dio.dart';

import '../datasources/sync_queue_datasource.dart';
import '../models/sync_operation_model.dart';

class SyncService {
  final Dio dio;
  final SyncQueueDatasource queueDatasource;

  SyncService({
    required this.dio,
    required this.queueDatasource,
  });

  Future<void> syncPendingOperations() async {
    final operations =
    await queueDatasource.getPendingOperations();

    for (final operation in operations) {
      await _syncOperation(operation);
    }
  }

  Future<void> _syncOperation(
      SyncOperationModel operation,
      ) async {
    var retryCount = operation.retryCount;

    while (retryCount < 3) {
      try {
        switch (operation.operationType) {
          case 'add':
            await dio.post('/users/add', data: operation.data);
            break;

          case 'update':
            await dio.put(
              '/users/${operation.contactId}',
              data: operation.data,
            );
            break;

          case 'delete':
            await dio.delete('/users/${operation.contactId}');
            break;

          default:
            await queueDatasource.updateOperation(
              operation.copyWith(status: 'failed'),
            );
            return;
        }

        await queueDatasource.removeOperation(
          operation.operationId,
        );

        return;
      } catch (e) {
        retryCount++;

        if (retryCount >= 3) {
          await queueDatasource.updateOperation(
            operation.copyWith(
              status: 'failed',
              retryCount: retryCount,
            ),
          );
          return;
        }

        await queueDatasource.updateOperation(
          operation.copyWith(
            retryCount: retryCount,
          ),
        );

        final delaySeconds = pow(2, retryCount).toInt();

        await Future.delayed(
          Duration(seconds: delaySeconds),
        );
      }
    }
  }
}

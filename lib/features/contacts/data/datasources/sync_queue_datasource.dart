
import 'package:hive_flutter/hive_flutter.dart';

import '../models/sync_operation_model.dart';

class SyncQueueDatasource {
  static const String boxName = 'syncQueueBox';
  static const String key = 'operations';

  Future<Box> get _box async {
    return Hive.openBox(boxName);
  }

  Future<List<SyncOperationModel>> getAllOperations() async {
    final box = await _box;
    final List data = box.get(key, defaultValue: []);

    return data.map((item) {
      return SyncOperationModel.fromJson(
        Map<String, dynamic>.from(item),
      );
    }).toList();
  }

  Future<void> addOperation(SyncOperationModel operation) async {
    final operations = await getAllOperations();

    operations.add(operation);

    await _save(operations);
  }

  Future<List<SyncOperationModel>> getPendingOperations() async {
    final operations = await getAllOperations();

    return operations.where((operation) {
      return operation.status == 'pending';
    }).toList();
  }

  Future<void> updateOperation(
      SyncOperationModel updatedOperation,
      ) async {
    final operations = await getAllOperations();

    final index = operations.indexWhere(
          (operation) =>
      operation.operationId == updatedOperation.operationId,
    );

    if (index != -1) {
      operations[index] = updatedOperation;
      await _save(operations);
    }
  }

  Future<void> removeOperation(String operationId) async {
    final operations = await getAllOperations();

    operations.removeWhere(
          (operation) => operation.operationId == operationId,
    );

    await _save(operations);
  }

  Future<void> _save(List<SyncOperationModel> operations) async {
    final box = await _box;

    await box.put(
      key,
      operations.map((operation) => operation.toJson()).toList(),
    );
  }
}

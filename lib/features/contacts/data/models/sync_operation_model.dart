
class SyncOperationModel {
  final String operationId;
  final String operationType;
  final int contactId;
  final Map<String, dynamic> data;
  final String status;
  final int retryCount;

  SyncOperationModel({
    required this.operationId,
    required this.operationType,
    required this.contactId,
    required this.data,
    this.status = 'pending',
    this.retryCount = 0,
  });

  Map<String, dynamic> toJson() {
    return {
      'operationId': operationId,
      'operationType': operationType,
      'contactId': contactId,
      'data': data,
      'status': status,
      'retryCount': retryCount,
    };
  }

  factory SyncOperationModel.fromJson(Map<String, dynamic> json) {
    return SyncOperationModel(
      operationId: json['operationId'],
      operationType: json['operationType'],
      contactId: json['contactId'],
      data: Map<String, dynamic>.from(json['data']),
      status: json['status'] ?? 'pending',
      retryCount: json['retryCount'] ?? 0,
    );
  }
}

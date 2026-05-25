class TransactionModel {
  final int transId;
  final String transDesc;
  final String transStatus;
  final String transDateTime;

  TransactionModel({
    required this.transId,
    required this.transDesc,
    required this.transStatus,
    required this.transDateTime,
  });

  Map<String, dynamic> toMap() {
    return {
      'TransID': transId,
      'TransDesc': transDesc,
      'TransStatus': transStatus,
      'TransDateTime': transDateTime,
    };
  }

  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      transId: map['TransID'],
      transDesc: map['TransDesc'],
      transStatus: map['TransStatus'],
      transDateTime: map['TransDateTime'],
    );
  }
}

import '../model/transaction_model.dart';
import 'transaction_db.dart';

class TransactionRepository {
  final db = TransactionDatabase.instance;

  Future<void> insertSampleData() async {
    final sampleData = [
      TransactionModel(
        transId: 1,
        transDesc: 'UpdateTask',
        transStatus: 'Success',
        transDateTime: '12-05-2022 10:00',
      ),
      TransactionModel(
        transId: 2,
        transDesc: 'UpdateStatus',
        transStatus: 'Pending',
        transDateTime: '12-05-2022 11:00',
      ),
      TransactionModel(
        transId: 3,
        transDesc: 'UpdatePerson',
        transStatus: 'Error',
        transDateTime: '12-05-2022 11:02',
      ),
      TransactionModel(
        transId: 4,
        transDesc: 'UpdateTask',
        transStatus: 'Success',
        transDateTime: '13-05-2022 10:00 ',
      ),
      TransactionModel(
        transId: 5,
        transDesc: 'UpdateStatus',
        transStatus: 'pending',
        transDateTime: '13-05-2022 11:00 ',
      ),
    ];

    for (final item in sampleData) {
      await db.insertTransaction(item.toMap());
    }
  }

  Future<List<TransactionModel>> getErrorTransactions() async {
    final result = await db.getErrorTransactions();

    return result.map((each) => TransactionModel.fromMap(each)).toList();
  }

  Future<List<TransactionModel>> getAllTransactions() async {
    final result = await db.getAllTransactions();

    return result.map((each) => TransactionModel.fromMap(each)).toList();
  }
}

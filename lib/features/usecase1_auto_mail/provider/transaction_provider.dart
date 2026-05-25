import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/transaction_repository.dart';
import '../model/transaction_model.dart';

final transactionRepositoryProvider = Provider(
  (ref) => TransactionRepository(),
);

final transactionListProvider = FutureProvider<List<TransactionModel>>((
  ref,
) async {
  final repo = ref.read(transactionRepositoryProvider);

  return repo.getAllTransactions();
});

final errorTransactionProvider = FutureProvider<List<TransactionModel>>((
  ref,
) async {
  final repo = ref.read(transactionRepositoryProvider);

  return repo.getErrorTransactions();
});

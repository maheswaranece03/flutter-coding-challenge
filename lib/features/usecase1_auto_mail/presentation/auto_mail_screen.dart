import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/transaction_repository.dart';
import '../provider/transaction_provider.dart';
import '../service/email_service.dart';

class AutoMailScreen extends ConsumerStatefulWidget {
  const AutoMailScreen({super.key});

  @override
  ConsumerState<AutoMailScreen> createState() => _AutoMailScreenState();
}

class _AutoMailScreenState extends ConsumerState<AutoMailScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() async {
      await ref.read(transactionRepositoryProvider).insertSampleData();

      ref.refresh(transactionListProvider);
      ref.refresh(errorTransactionProvider);
    });
  }

  @override
  Widget build(BuildContext context) {
    final transactions = ref.watch(transactionListProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Use Case 1')),
      body: transactions.when(
        data: (data) {
          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    final item = data[index];

                    return ListTile(
                      title: Text(item.transDesc),
                      subtitle: Text(item.transDateTime),
                      trailing: Text(item.transStatus),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: ElevatedButton(
                  onPressed: () async {
                    final errors = await ref.read(
                      errorTransactionProvider.future,
                    );

                    await EmailService.sendErrorMail(errors);
                  },
                  child: const Text('Send Error Mail'),
                ),
              ),
            ],
          );
        },
        error: (e, _) => Center(child: Text(e.toString())),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}

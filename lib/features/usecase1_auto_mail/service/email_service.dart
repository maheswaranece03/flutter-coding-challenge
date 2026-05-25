import 'package:url_launcher/url_launcher.dart';

import '../model/transaction_model.dart';

class EmailService {
  static Future<void> sendErrorMail(List<TransactionModel> errors) async {
    if (errors.isEmpty) return;

    String body = 'Error Records:\n\n';

    for (final item in errors) {
      body +=
          'ID: ${item.transId}\n'
          'Description: ${item.transDesc}\n'
          'Status: ${item.transStatus}\n'
          'Date: ${item.transDateTime}\n\n';
    }

    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: 'admin@gmail.com',
      query: 'subject=Daily Error Report&body=${Uri.encodeComponent(body)}',
    );

    await launchUrl(emailUri);
  }
}

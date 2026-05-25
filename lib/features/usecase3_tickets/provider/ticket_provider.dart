import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../model/ticket_model.dart';
import '../service/ticket_service.dart';

final ticketServiceProvider = Provider((ref) => TicketService());

final ticketListProvider = StreamProvider<List<TicketModel>>((ref) {
  return ref.read(ticketServiceProvider).getTickets();
});

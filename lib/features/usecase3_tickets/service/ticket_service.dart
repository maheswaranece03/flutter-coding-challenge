import 'package:cloud_firestore/cloud_firestore.dart';

import '../model/ticket_model.dart';

class TicketService {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<void> addTicket(TicketModel ticket) async {
    await firestore.collection('tickets').add(ticket.toMap());
  }

  Stream<List<TicketModel>> getTickets() {
    return firestore.collection('tickets').snapshots().map((snapshot) {
      return snapshot.docs
          .map((each) => TicketModel.fromMap(each.data()))
          .toList();
    });
  }
}

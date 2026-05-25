class TicketModel {
  final String title;
  final String description;
  final String location;
  final String date;
  final String attachment;

  TicketModel({
    required this.title,
    required this.description,
    required this.location,
    required this.date,
    required this.attachment,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'location': location,
      'date': date,
      'attachment': attachment,
    };
  }

  factory TicketModel.fromMap(Map<String, dynamic> map) {
    return TicketModel(
      title: map['title'],
      description: map['description'],
      location: map['location'],
      date: map['date'],
      attachment: map['attachment'],
    );
  }
}

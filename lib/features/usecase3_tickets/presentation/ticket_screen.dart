import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../model/ticket_model.dart';
import '../provider/ticket_provider.dart';
import '../service/notification_service.dart';

class TicketScreen extends ConsumerStatefulWidget {
  const TicketScreen({super.key});

  @override
  ConsumerState<TicketScreen> createState() => _TicketScreenState();
}

class _TicketScreenState extends ConsumerState<TicketScreen> {
  final titleController = TextEditingController();

  final descriptionController = TextEditingController();

  final locationController = TextEditingController();

  File? image;

  Future<void> pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);

    if (picked != null) {
      setState(() {
        image = File(picked.path);
      });
    }
  }

  Future<void> submitTicket() async {
    final ticket = TicketModel(
      title: titleController.text,
      description: descriptionController.text,
      location: locationController.text,
      date: DateFormat('dd-MM-yyyy').format(DateTime.now()),
      attachment: image?.path ?? '',
    );

    await ref.read(ticketServiceProvider).addTicket(ticket);

    Timer(const Duration(minutes: 1), () async {
      await NotificationService.showNotification();
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Ticket Created')));

    titleController.clear();
    descriptionController.clear();
    locationController.clear();

    setState(() {
      image = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final tickets = ref.watch(ticketListProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Tickets')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: 'Problem Title'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Problem Description',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: locationController,
                decoration: const InputDecoration(labelText: 'Location'),
              ),
              const SizedBox(height: 10),
              TextField(
                readOnly: true,
                decoration: InputDecoration(
                  labelText: DateFormat('dd-MM-yyyy').format(DateTime.now()),
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: pickImage,
                child: const Text('Pick Attachment'),
              ),
              if (image != null)
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Image.file(image!, height: 100),
                ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: submitTicket,
                child: const Text('Submit Ticket'),
              ),
              const SizedBox(height: 20),
              const Divider(),
              const SizedBox(height: 10),
              const Text(
                'Created Tickets',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 300,
                child: tickets.when(
                  data: (data) {
                    return ListView.builder(
                      itemCount: data.length,
                      itemBuilder: (context, index) {
                        final ticket = data[index];

                        return Card(
                          child: ListTile(
                            title: Text(ticket.title),
                            subtitle: Text(ticket.description),
                            trailing: Text(ticket.date),
                          ),
                        );
                      },
                    );
                  },
                  error: (e, _) => Center(child: Text(e.toString())),
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

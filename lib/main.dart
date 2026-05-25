import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'features/usecase1_auto_mail/presentation/auto_mail_screen.dart';
import 'features/usecase2_github/presentation/github_repo_screen.dart';
import 'features/usecase3_tickets/presentation/ticket_screen.dart';
import 'features/usecase3_tickets/service/notification_service.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await NotificationService.init();

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Coding Challenge',
      theme: ThemeData(primarySwatch: Colors.blue),

      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Coding Challenges')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AutoMailScreen()),
              );
            },
            child: const Text('Use Case 1'),
          ),

          const SizedBox(height: 15),

          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const GithubRepoScreen()),
              );
            },
            child: const Text('Use Case 2'),
          ),

          const SizedBox(height: 15),

          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const TicketScreen()),
              );
            },
            child: const Text('Use Case 3'),
          ),
        ],
      ),
    );
  }
}

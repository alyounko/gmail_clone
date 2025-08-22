// lib/main.dart

import 'package:flutter/material.dart';
import 'screens/inbox_screen.dart'; // Import your new screen

void main() {
  runApp(const GmailCloneApp());
}

class GmailCloneApp extends StatelessWidget {
  const GmailCloneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gmail Clone',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF1F1F1F),
        colorScheme: const ColorScheme.dark(
          primary: Colors.blue,
          secondary: Colors.blue,
        ),
      ),
      home: const GmailInboxScreen(), 
      debugShowCheckedModeBanner: false,
    );
  }
}
import 'package:flutter/material.dart';
import '../models/email_model.dart';

class EmailDetailScreen extends StatelessWidget {
  final Email email;
  // This function will be passed from the inbox screen to update the state.
  final VoidCallback onStatusChanged;

  const EmailDetailScreen({
    super.key,
    required this.email,
    required this.onStatusChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1F1F1F),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.archive_outlined), onPressed: () {}),
          IconButton(icon: const Icon(Icons.delete_outline), onPressed: () {}),
          // This button will now toggle the read/unread status.
          IconButton(
            icon: Icon(email.isUnread ? Icons.mark_email_read_outlined : Icons.mark_email_unread_outlined),
            onPressed: onStatusChanged,
          ),
          IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              email.subject,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: email.avatarColor,
                  child: ClipOval(child: email.avatar),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        email.sender,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      const Text('to me', style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                ),
                Text(
                  email.time,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
                IconButton(
                  icon: const Icon(Icons.star_border, color: Colors.grey),
                  onPressed: () {},
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              email.fullBody,
              style: const TextStyle(fontSize: 16, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}

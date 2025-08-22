import 'package:flutter/material.dart';
import '../models/email_model.dart';

class EmailListItem extends StatelessWidget {
  final Email email;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  const EmailListItem({
    super.key,
    required this.email,
    required this.onTap,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    
    final textColor = email.isUnread ? Colors.white : Colors.grey;

    return InkWell(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Container(
        color: email.isUnread ? const Color(0xFF2A2A2A) : Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: email.avatarColor,
              child: ClipOval(child: email.avatar),
            ),
            const SizedBox(width: 16.0),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          email.sender,
                          style: TextStyle(
                            fontWeight: email.isUnread ? FontWeight.bold : FontWeight.normal,
                            fontSize: 16,
                           
                            color: textColor,
                          ),
                        ),
                      ),
                      if (email.hasNewTag)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                              color: email.avatarColor,
                              borderRadius: BorderRadius.circular(4)),
                          child: const Text('99+ new',
                              style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold)),
                        )
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    email.subject,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: email.isUnread ? FontWeight.bold : FontWeight.normal,
                      fontSize: 14,
                     
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    email.body,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8.0),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  email.time,
                  style: TextStyle(
                    color: email.isUnread ? Colors.blueAccent : Colors.grey,
                    fontWeight: email.isUnread ? FontWeight.bold : FontWeight.normal,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 8),
                const Icon(Icons.star_border, color: Colors.grey, size: 22),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

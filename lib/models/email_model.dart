import 'package:flutter/material.dart';

class Email {
  final String sender;
  final String subject;
  final String body;
  final String fullBody;
  final String time;
  bool isUnread;
  final Widget avatar;
  final Color avatarColor;
  final bool hasNewTag;

  Email({
    required this.sender,
    required this.subject,
    required this.body,
    required this.fullBody,
    required this.time,
    this.isUnread = false,
    required this.avatar,
    required this.avatarColor,
    this.hasNewTag = false,
  });
}

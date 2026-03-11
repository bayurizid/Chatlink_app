import 'package:flutter/material.dart';

class ChatAvatar extends StatelessWidget {
  final bool isPersonal;
  final Map<String, dynamic> chat;

  const ChatAvatar({
    super.key,
    required this.isPersonal,
    required this.chat,
  });

  @override
  Widget build(BuildContext context) {
    if (isPersonal) {
      return CircleAvatar(
        radius: 28,
        backgroundImage: AssetImage(chat["img"]),
      );
    } else {
      return const CircleAvatar(
        radius: 28,
        backgroundImage:
            AssetImage("assets/profilpic/TemanKampus.png"),
      );
    }
  }
}
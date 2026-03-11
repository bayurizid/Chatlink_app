import 'package:flutter/material.dart';

class ChatTrailing extends StatelessWidget {
  final Map<String, dynamic> chat;

  const ChatTrailing({super.key, required this.chat});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          chat["time"],
          style: const TextStyle(fontSize: 12),
        ),
        const SizedBox(height: 4),
        chat["unread"] > 0
            ? Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  color: Color(0xFFD16C5B),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  chat["unread"].toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                  ),
                ),
              )
            : const Icon(
                Icons.done_all,
                size: 18,
                color: Color(0xFFD16C5B),
              ),
      ],
    );
  }
}
import 'package:flutter/material.dart';

class CallsPage extends StatelessWidget {
  const CallsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final calls = [
      {
        "name": "Bu Inah",
        "time": "Today, 09:15",
        "img": "assets/profilpic/Bu Inah.jpg",
        "type": "incoming"
      },
      {
        "name": "Dudung",
        "time": "Yesterday, 22:10",
        "img": "assets/profilpic/Dudung.jpg",
        "type": "outgoing"
      },
      {
        "name": "Nunung",
        "time": "Yesterday, 20:05",
        "img": "assets/profilpic/Nunung.jpg",
        "type": "missed"
      },
      {
        "name": "Pak Somat",
        "time": "Monday, 18:40",
        "img": "assets/profilpic/Pak Somat.jpg",
        "type": "incoming"
      },
    ];

    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.all(20),
          child: Text(
            "Calls",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Expanded(
          child: ListView.separated(
            itemCount: calls.length,
            itemBuilder: (context, index) {
              final call = calls[index];

              IconData icon;
              Color color;

              if (call["type"] == "incoming") {
                icon = Icons.call_received;
                color = Colors.green;
              } else if (call["type"] == "outgoing") {
                icon = Icons.call_made;
                color = Colors.blue;
              } else {
                icon = Icons.call_missed;
                color = Colors.red;
              }

              return ListTile(
                leading: CircleAvatar(
                  radius: 28,
                  backgroundImage: AssetImage(call["img"] as String),
                ),
                title: Text(
                  call["name"] as String,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Row(
                  children: [
                    Icon(
                      icon,
                      size: 16,
                      color: color,
                    ),
                    const SizedBox(width: 6),
                    Text(call["time"] as String),
                  ],
                ),
                trailing: const Icon(
                  Icons.call,
                  color: Color(0xFF8D5B4C),
                ),
              );
            },
            separatorBuilder: (context, index) {
              return const Divider();
            },
          ),
        ),
      ],
    );
  }
}

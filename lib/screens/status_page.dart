import 'package:flutter/material.dart';

class StatusPage extends StatelessWidget {
  const StatusPage({super.key});

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.all(20),
          child: Text(
            "Status",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Expanded(
          child: ListView(
            children: [
              ListTile(
                leading: const CircleAvatar(
                  radius: 28,
                  child: Icon(Icons.person),
                ),
                title: const Text(
                  "My Status",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: const Text("Tap to add status update"),
                trailing: const Icon(Icons.add_circle_outline),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Text(
                  "Recent Updates",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                  ),
                ),
              ),
              const ListTile(
                leading: CircleAvatar(
                  radius: 28,
                  backgroundImage: AssetImage("assets/profilpic/Bu Inah.jpg"),
                ),
                title: Text("Bu Inah"),
                subtitle: Text("Today, 08:20"),
              ),
              const ListTile(
                leading: CircleAvatar(
                  radius: 28,
                  backgroundImage: AssetImage("assets/profilpic/Dudung.jpg"),
                ),
                title: Text("Dudung"),
                subtitle: Text("Today, 07:10"),
              ),
              const ListTile(
                leading: CircleAvatar(
                  radius: 28,
                  backgroundImage: AssetImage("assets/profilpic/Nunung.jpg"),
                ),
                title: Text("Nunung"),
                subtitle: Text("Yesterday, 22:40"),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Text(
                  "Viewed Updates",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                  ),
                ),
              ),
              const ListTile(
                leading: CircleAvatar(
                  radius: 28,
                  backgroundImage: AssetImage("assets/profilpic/Nipon.jpg"),
                ),
                title: Text("Nipon"),
                subtitle: Text("Yesterday, 19:30"),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

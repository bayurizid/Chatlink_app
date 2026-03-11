import 'package:flutter/material.dart';
import '../main.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {

    bool isDark = Theme.of(context).brightness == Brightness.dark;

    final List<Widget> items = [

      const Padding(
        padding: EdgeInsets.all(20),
        child: Text(
          "Settings",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      const ListTile(
        leading: Icon(Icons.person_outline),
        title: Text("Account"),
        subtitle: Text("Privacy, security, change number"),
      ),

      SwitchListTile(
        title: const Text("Dark Mode"),
        subtitle: const Text("Enable dark theme across the app"),
        secondary: Icon(
          isDark ? Icons.dark_mode : Icons.light_mode,
        ),
        value: isDark,
        onChanged: (value) {
          themeNotifier.value =
              value ? ThemeMode.dark : ThemeMode.light;
        },
      ),
    ];

    return ListView.custom(
      childrenDelegate: SliverChildListDelegate(items),
    );
  }
}